"""Emit native Swift functions and relocatable tables from the reference IR.

LLVM supplies type layout and constants. Basic-block arguments implement phi
nodes with parallel assignment. Cross-block temporaries live in function scope.
Nothing in the Swift package loads or executes LLVM IR.
"""
import collections
import json
from pathlib import Path
import re
import shutil
import struct
import sys
from structure import ExplicitFlow, structured

watch = "--watch32" in sys.argv
model = json.loads(Path(sys.argv[1]).read_text())
output = Path(sys.argv[3])
generated = output / ("Watch32" if watch else "Generated")
tables = output / "Tables"
generated.mkdir(exist_ok=True)
tables.mkdir(exist_ok=True)
if not watch: shutil.copyfile(sys.argv[2], tables / "Setup.bin")
functions = model["functions"]
types = {"p":"Int64", "i64":"Int64", "i32":"Int32", "i16":"Int16", "i8":"Int8",
         "i1":"Bool", "f":"Float", "d":"Double", "v":"Void"}
if watch: types.update({"p":"Int32","[4 x i32]":"SIMD4<Int32>"})
word = "Int32" if watch else "Int64"
header = "// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.\n"
def ident(s):
    return re.sub(r'[^A-Za-z_0-9]', '_', s)
def var(s):
    return "v_" + ident(s)
def fn(s):
    return ("watch_" if watch else "port_") + ident(s)
def convention(args, result):
    return "@convention(c) (" + ", ".join(types[a] for a in args) + ") -> " + types[result]
def address(s):
    f = functions[s]
    return word + "(truncatingIfNeeded: unsafeBitCast(" + fn(s) + " as " + convention([t for n,t in f['args']],f['result']) + ", to: Int.self))"
def value(s, t=None):
    if s.startswith('%'): return var(s[1:])
    if s.startswith('@'): return address(s[1:])
    if s.startswith('&'): return ("watchTableBase + " if watch else "tableBase + ") + s[1:]
    if s.startswith('#'): return types[t] + "(bitPattern: " + s[1:] + ")"
    if t == '[4 x i32]' and s=='0': return 'SIMD4<Int32>.zero'
    if t == 'i1': return "false" if s=='0' else 'true'
    return s
def signature(name, f, visibility=''):
    args = ', '.join('_ '+var(n)+': '+types[t] for n,t in f['args'])
    return visibility+'func '+fn(name)+'('+args+') -> '+types[f['result']]
def unsigned(expr,t):
    return 'U'+types[t]+'(bitPattern: '+expr+')'

def emit(name, f):
    public = name.startswith(('vorbis_', 'ov_')) or name == '_book_unquantize'
    visibility = '@_spi(Port) public ' if public else ''
    lines = [signature(name, f, visibility)+' {']
    if not watch and name == 'vorbis_ftoi':
        return lines + ['    referenceRound(v_f)', '}']
    blocks = dict(f['blocks'])
    ids = {b:i for i,b in enumerate(blocks)}
    origins, phis, shared, used = {}, {}, set(), set()
    for b, instrs in blocks.items():
        for i in instrs:
            origins[i['id']] = (b, i['type'])
            if i['op'] == 'phi':
                phis.setdefault(b, []).append(i)
                shared.add(i['id'])
    for b,instrs in blocks.items():
        for i in instrs:
            for token in flatten(i['args']):
                if isinstance(token,str) and token.startswith('%') and token[1:] in origins:
                    used.add(token[1:])
                    if origins[token[1:]][0] != b or i['op']=='phi': shared.add(token[1:])
    for n in sorted(shared):
        t=origins[n][1]
        lines.append('    var '+var(n)+': '+types[t]+' = '+value('0',t))
    if any(i['op']=='alloca' for instrs in blocks.values() for i in instrs):
        lines += ['    var stack = ScratchStorage()', '    defer { stack.release() }']
    preamble = list(lines)
    bodies, edges = {}, {}
    many=len(blocks)>1
    if many: lines += ['    var block = 0', '    while true {','        switch block {']
    indent = '            ' if many else '    '
    for b,instrs in blocks.items():
        if many: lines.append('        case '+str(ids[b])+': // '+b)
        start = len(lines)
        def jump(dest):
            dest=dest.removeprefix('%')
            assigns=[]
            for p in phis.get(dest,[]):
                incoming=dict(p['args'])[b]
                if incoming != '%' + p['id']:
                    assigns.append((var(p['id']),value(incoming,p['type'])))
            out=[]
            if assigns:
                left,right=zip(*assigns)
                out.append(left[0]+' = '+right[0] if len(left)==1 else '('+', '.join(left)+') = ('+', '.join(right)+')')
            edges[b, dest] = out
            return out+['block = '+str(ids[dest]),'continue']
        for i in instrs:
            op,t,a = i['op'],i['type'],i['args']
            x=i.get('from')
            args=[value(k,x) if isinstance(k,str) else k for k in a]
            def put(s): lines.append(indent+s)
            if op in ('br','switch'):
                bodies[b] = [line[len(indent):] for line in lines[start:]]
            if op=='phi': continue
            if op=='ret':
                put('return'+(' '+value(a[0],f['result']) if a else '')); continue
            if op=='br':
                if len(a)==1: seq=jump(a[0])
                else: seq=['if '+value(a[0],'i1')+' {']+['    '+s for s in jump(a[1])]+['}']+jump(a[2])
                for s in seq: put(s)
                continue
            if op=='switch':
                put('switch '+args[0]+' {')
                for val,dest in zip(a[2::2],a[3::2]):
                    put('case '+val+':')
                    for s in jump(dest): put('    '+s)
                put('default:')
                for s in jump(a[1]): put('    '+s)
                put('}'); continue
            if op=='unreachable': put('preconditionFailure("Unreachable reference branch")'); continue
            if op=='store':
                put('store('+args[1]+', '+types[x]+'('+args[0]+'))'); continue
            if op=='alloca': e=word+'(truncatingIfNeeded: stack.allocate('+str(i['size'])+' * Int('+args[0]+')))'
            elif op=='load': e='load('+args[0]+', '+types[t]+'.self)'
            elif op=='getelementptr':
                parts=['('+args[0]+')']
                if a[1]: parts+=['('+str(a[1])+')']
                for index,scale in a[2:]: parts+=['('+word+'(truncatingIfNeeded: '+value(index)+') &* '+str(scale)+')']
                e=' &+ '.join(parts)
            elif op=='call':
                target=a[-1]; params=i['signature']
                if target.startswith('@'): callee=fn(target[1:])
                else: callee='unsafeBitCast(Int(truncatingIfNeeded: '+value(target)+'), to: ('+convention(params,t)+').self)'
                e=callee+'('+', '.join(value(v,p) for v,p in zip(a,params))+')'
            elif op=='extractvalue': e=args[0]+'['+str(i['index'])+']'
            elif op=='insertvalue': e='replacingLane('+value(a[0],x)+', '+str(i['index'])+', '+value(a[1],'i32')+')'
            elif op=='select': e=value(a[0],'i1')+' ? '+value(a[1],t)+' : '+value(a[2],t)
            elif op in ('fcmp','icmp'):
                pred=i['predicate']
                cmp={'eq':'==','ne':'!=','lt':'<','le':'<=','gt':'>','ge':'>='}[pred[-2:]]
                left,right=args
                if op=='icmp' and pred.startswith('u'): left,right=unsigned(left,x),unsigned(right,x)
                e=left+' '+cmp+' '+right
                if op=='fcmp' and pred.startswith('u') and pred!='une':
                    e='!('+left+' '+{'<':'>=','>':'<=','<=':'>','>=':'<','==':'!='}[cmp]+' '+right+')'
            elif op in ('and','or','xor') and t=='i1':
                e=args[0]+{'and':' && ','or':' || ','xor':' != '}[op]+args[1]
            elif op in operators: e= (' '+operators[op]+' ').join(args)
            elif op in ('lshr','udiv'):
                e=types[t]+'(bitPattern: '+unsigned(args[0],t)+(' >> '+args[1] if op=='lshr' else ' / '+unsigned(args[1],t))+')'
            elif op=='fneg': e='-('+args[0]+')'
            elif op in ('sext','zext','trunc','ptrtoint','inttoptr'):
                if x=='i1': e=args[0]+' ? '+('-1' if op=='sext' else '1')+' : 0'
                elif t=='i1': e='('+args[0]+' & 1) != 0'
                else: e=types[t]+'(truncatingIfNeeded: '+(unsigned(args[0],x) if op=='zext' else args[0])+')'
            elif op in ('fpext','fptrunc','sitofp','uitofp'): e=types[t]+'('+(unsigned(args[0],x) if op=='uitofp' else args[0])+')'
            elif op=='fptosi': e='truncateInteger('+args[0]+', '+types[t]+'.self)'
            elif op=='bitcast':
                e = 'Int32(bitPattern: '+args[0]+'.bitPattern)' if x=='f' else 'Float(bitPattern: UInt32(bitPattern: '+args[0]+'))'
            else: raise ValueError((name,i))
            if t=='v': put(e)
            elif i['id'] not in used:
                if op=='call': put('_ = '+e)
                elif op=='load': put('_ = '+e)
                else: put('let _: '+types[t]+' = '+e)
            else: put(('' if i['id'] in shared else 'let ')+var(i['id'])+('' if i['id'] in shared else ': '+types[t])+' = '+e)
        if b not in bodies:
            bodies[b] = [line[len(indent):] for line in lines[start:]]
    if many:
        try:
            flow = structured(blocks, bodies, lambda b,t: edges[b,t], value)
            return preamble + flow + ['}']
        except ExplicitFlow:
            pass
    if many: lines+=['        default: preconditionFailure("Invalid reference block")','        }','    }']
    return lines+['}']

def flatten(seq):
    for it in seq:
        if isinstance(it,list): yield from flatten(it)
        else: yield it

operators={'add':'&+','sub':'&-','mul':'&*','fadd':'+','fsub':'-','fmul':'*','fdiv':'/','sdiv':'/','srem':'%','and':'&','or':'|','xor':'^','ashr':'>>','shl':'<<'}
units = json.loads((Path(sys.argv[1]).parent/'units.json').read_text())
all_code = collections.defaultdict(list)
for name,f in functions.items():
    if not f['blocks']: continue
    # O0 emits a separate copy of a few static inline functions in each unit.
    if not watch and name.startswith('vorbis_ftoi.') and len(f['args'])==1:
        code=[signature(name,f)+' { referenceRound('+var(f['args'][0][0])+') }']
    else: code=emit(name,f)
    if not watch and name=='vorbis_synthesis_headerin':
        code[0] = code[0].replace('@_spi(Port) public ', '').replace('port_vorbis_synthesis_headerin(', 'parseHeader(')
    unit = units.get(name, units.get(re.sub(r'\.\d+$', '', name), 'Helpers'))
    all_code[unit].extend(code+[''])
data_relocs=bytearray()
func_relocs=[]
for off,target in model['relocations']:
    if isinstance(target,int): data_relocs+=struct.pack('<II',off,target)
    else: func_relocs.append('    store(base + '+str(off)+', '+address(target)+')')
if watch:
    from watch import support
    wide = json.loads(Path(sys.argv[5]).read_text())
    support(generated, model, wide, types, signature, fn, var, all_code, header,
            func_relocs, Path(sys.argv[2]).read_bytes(), data_relocs)
else:
    for unit,lines in all_code.items():
        (generated/(unit.capitalize()+'.swift')).write_text(header+'// Reference unit: lib/'+unit+'.c\n\n'+'\n'.join(lines))
    (tables/'Relocations.bin').write_bytes(data_relocs)
    (generated/'FunctionTable.swift').write_text(header+'func bindFunctions(_ base: Int64) {\n'+'\n'.join(func_relocs)+'\n}\n')

# The three public headers, not internal compiler visibility, define the C API.
if len(sys.argv) > 4:
    native = Path(sys.argv[4])
    headers = (native / "Sources/VorbisC/include/vorbis").glob("*.h")
    exports = set()
    for h in headers:
        text = re.sub(r'/\*.*?\*/', '', h.read_text(), flags=re.S)
        exports.update(re.findall(r'extern\s+(?:const\s+)?(?:void|int|long|double|float|char|ogg_int64_t|vorbis_info|vorbis_comment)[\s*]+(\w+)\s*\(',text))
    lines = [header, '#if _pointerBitWidth(_32)' if watch else '#if _pointerBitWidth(_64)', '@_spi(Port) import VorbisNativeDSP', '']
    for name in sorted(exports):
        f = functions[name]
        entry = 'vswift_'+name[3:] if name in ('ov_test_callbacks','ov_open_callbacks') else name
        arguments = [var(n) for n,t in f['args']]
        abi = f
        if watch and name in ('ov_test_callbacks', 'ov_open_callbacks'):
            abi = dict(f, args=f['args'][:-1]+[['callbacks','p']])
            arguments[-1] = 'UnsafeRawPointer(bitPattern: Int(v_callbacks))!.loadUnaligned(as: SIMD4<Int32>.self)'
        lines += ['@_cdecl("'+entry+'")', signature('export_'+name,abi,'public ')+' {',
                  '    '+fn(name)+'('+', '.join(arguments)+')', '}', '']
    (native/'Sources/Exports'/('WatchExports.swift' if watch else 'Exports.swift')).write_text('\n'.join(lines+['#endif','']))
