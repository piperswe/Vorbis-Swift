// Inspect the data layout and operations in the pinned scalar reference build.
// LLVM resolves constant expressions and struct padding before Swift emission.
#include "llvm/ADT/MapVector.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Operator.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/JSON.h"
#include "llvm/Support/SourceMgr.h"
#include <fstream>
#include <map>
using namespace llvm;
using namespace llvm::json;
using Array = llvm::json::Array;
using Object = llvm::json::Object;

static std::map<const llvm::Value *, std::string> names;
static std::map<const GlobalVariable *, uint64_t> offsets;
static std::vector<char> data;
static Array relocations;
static const DataLayout *layout;

static std::string name(const llvm::Value *v) {
    if (!names.count(v)) {
        std::string n = v->getName().str();
        if (n.empty()) n = "value" + std::to_string(names.size());
        names[v] = n;
    }
    return names[v];
}

static std::string type(Type *t) {
    if (t->isPointerTy()) return "p";
    if (t->isFloatTy()) return "f";
    if (t->isDoubleTy()) return "d";
    if (t->isVoidTy()) return "v";
    if (auto i = dyn_cast<IntegerType>(t)) return "i" + std::to_string(i->getBitWidth());
    std::string s;
    raw_string_ostream os(s);
    t->print(os);
    return s;
}

static void writeConstant(Constant *c, uint64_t off) {
    if (c->isNullValue() || isa<UndefValue>(c)) return;
    if (auto g = dyn_cast<GlobalValue>(c)) {
        if (auto var = dyn_cast<GlobalVariable>(g))
            relocations.push_back(Array{int64_t(off), int64_t(offsets.at(var))});
        else relocations.push_back(Array{int64_t(off), name(g)});
        return;
    }
    if (auto gep = dyn_cast<GEPOperator>(c)) {
        APInt delta(layout->getIndexSizeInBits(0), 0);
        auto base = cast<GlobalVariable>(gep->getPointerOperand());
        if (!gep->accumulateConstantOffset(*layout, delta)) abort();
        relocations.push_back(Array{int64_t(off), int64_t(offsets.at(base) + delta.getSExtValue())});
        return;
    }
    if (auto seq = dyn_cast<ConstantDataSequential>(c)) {
        auto bytes = seq->getRawDataValues();
        memcpy(data.data() + off, bytes.data(), bytes.size());
        return;
    }
    if (isa<ConstantInt, ConstantFP>(c)) {
        auto bits = isa<ConstantInt>(c) ? cast<ConstantInt>(c)->getValue() :
                    cast<ConstantFP>(c)->getValueAPF().bitcastToAPInt();
        uint64_t word = bits.getZExtValue();
        memcpy(data.data() + off, &word, layout->getTypeStoreSize(c->getType()));
        return;
    }
    if (auto st = dyn_cast<StructType>(c->getType())) {
        for (unsigned i = 0; i < c->getNumOperands(); ++i)
            writeConstant(c->getAggregateElement(i), off + layout->getStructLayout(st)->getElementOffset(i));
        return;
    }
    if (auto ar = dyn_cast<ArrayType>(c->getType())) {
        for (unsigned i = 0; i < ar->getNumElements(); ++i)
            writeConstant(c->getAggregateElement(i), off + i * layout->getTypeAllocSize(ar->getElementType()));
        return;
    }
    c->print(errs()); abort();
}

static std::string ref(const llvm::Value *v) {
    if (auto i = dyn_cast<ConstantInt>(v)) return std::to_string(i->getSExtValue());
    if (auto f = dyn_cast<ConstantFP>(v)) return "#" + std::to_string(f->getValueAPF().bitcastToAPInt().getZExtValue());
    if (isa<ConstantPointerNull, UndefValue>(v)) return "0";
    if (auto g = dyn_cast<GlobalVariable>(v)) return "&" + std::to_string(offsets.at(g));
    if (isa<Function>(v)) return "@" + name(v);
    if (auto gep = dyn_cast<GEPOperator>(v); gep && isa<Constant>(v)) {
        APInt delta(layout->getIndexSizeInBits(0), 0);
        if (!gep->accumulateConstantOffset(*layout, delta)) abort();
        return "&" + std::to_string(offsets.at(cast<GlobalVariable>(gep->getPointerOperand())) + delta.getSExtValue());
    }
    if (isa<Constant>(v)) { v->print(errs()); abort(); }
    return "%" + name(v);
}

int main(int argc, char **argv) {
    if (argc != 3) return 2;
    LLVMContext ctx;
    SMDiagnostic err;
    auto mod = parseIRFile(argv[1], err, ctx);
    if (!mod) { err.print(argv[0], errs()); return 1; }
    layout = &mod->getDataLayout();
    for (auto &g : mod->globals()) {
        auto off = alignTo(data.size(), g.getAlign().valueOrOne().value());
        offsets[&g] = off;
        data.resize(off + layout->getTypeAllocSize(g.getValueType()));
    }
    for (auto &g : mod->globals()) writeConstant(g.getInitializer(), offsets.at(&g));
    std::ofstream bytes(argv[2], std::ios::binary);
    bytes.write(data.data(), data.size());
    Object functions;
    Object structures;
    for (auto st : mod->getIdentifiedStructTypes()) {
        if (st->isOpaque()) continue;
        Array fields;
        for (unsigned i = 0; i < st->getNumElements(); ++i)
            fields.push_back(int64_t(layout->getStructLayout(st)->getElementOffset(i)));
        structures[st->getName()] = Object{{"size",int64_t(layout->getTypeAllocSize(st))},{"offsets",std::move(fields)}};
    }
    for (auto &f : *mod) {
        names.clear();
        Array args, blocks;
        for (auto &a : f.args()) args.push_back(Array{name(&a),type(a.getType())});
        for (auto &bb : f) {
            Array lines;
            for (auto &inst : bb) {
                Object row{{"op",inst.getOpcodeName()},{"type",type(inst.getType())},{"id",name(&inst)}};
                Array operands;
                if (auto gep = dyn_cast<GetElementPtrInst>(&inst)) {
                    SmallMapVector<llvm::Value *, APInt, 4> terms;
                    APInt constant(layout->getIndexSizeInBits(0),0);
                    if (!gep->collectOffset(*layout,layout->getIndexSizeInBits(0),terms,constant)) abort();
                    operands.push_back(ref(gep->getPointerOperand()));
                    operands.push_back(constant.getSExtValue());
                    for (auto &term : terms)
                        operands.push_back(Array{ref(term.first),term.second.getSExtValue()});
                } else if (auto sw = dyn_cast<SwitchInst>(&inst)) {
                    operands.push_back(ref(sw->getCondition()));
                    operands.push_back(ref(sw->getDefaultDest()));
                    for (auto entry : sw->cases()) {
                        operands.push_back(ref(entry.getCaseValue()));
                        operands.push_back(ref(entry.getCaseSuccessor()));
                    }
                } else if (auto phi = dyn_cast<PHINode>(&inst)) {
                    for (unsigned i = 0; i < phi->getNumIncomingValues(); ++i)
                        operands.push_back(Array{name(phi->getIncomingBlock(i)),ref(phi->getIncomingValue(i))});
                } else {
                    for (auto &op : inst.operands()) operands.push_back(ref(op.get()));
                }
                if (auto e = dyn_cast<ExtractValueInst>(&inst)) row["index"] = int64_t(e->getIndices().front());
                if (auto e = dyn_cast<InsertValueInst>(&inst)) row["index"] = int64_t(e->getIndices().front());
                if (auto a = dyn_cast<AllocaInst>(&inst))
                    row["size"] = int64_t(layout->getTypeAllocSize(a->getAllocatedType()));
                if (auto cmp = dyn_cast<CmpInst>(&inst)) row["predicate"] = CmpInst::getPredicateName(cmp->getPredicate());
                if (inst.getNumOperands()) row["from"] = type(inst.getOperand(0)->getType());
                if (auto call = dyn_cast<CallBase>(&inst)) {
                    Array signature;
                    for (auto t : call->getFunctionType()->params()) signature.push_back(type(t));
                    row["signature"] = std::move(signature);
                }
                row["args"] = std::move(operands);
                lines.push_back(std::move(row));
            }
            blocks.push_back(Array{name(&bb),std::move(lines)});
        }
        functions[f.getName()] = Object{{"result",type(f.getReturnType())},{"args",std::move(args)},{"blocks",std::move(blocks)}};
    }
    outs() << llvm::json::Value(Object{{"functions",std::move(functions)},{"relocations",std::move(relocations)},{"structures",std::move(structures)}});
}
