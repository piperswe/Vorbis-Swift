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

model = json.loads(Path(sys.argv[1]).read_text())
output = Path(sys.argv[3])
generated = output / "Generated"
tables = output / "Tables"
generated.mkdir(exist_ok=True)
tables.mkdir(exist_ok=True)
shutil.copyfile(sys.argv[2], tables / "Setup.bin")
functions = model["functions"]
types = {"p":"Int64", "i64":"Int64", "i32":"Int32", "i16":"Int16", "i8":"Int8",
         "i1":"Bool", "f":"Float", "d":"Double", "v":"Void"}
header = "// Generated from Xiph.Org libvorbis 1.3.7 by Tools/Port. See LICENSE.\n"
def ident(s):
    return re.sub(r'[^A-Za-z_0-9]', '_', s)
def var(s):
    return "v_" + ident(s)
def fn(s):
    return "port_" + ident(s)
def swift_signature(args, result):
    return tuple(types[t] for t in args), types[result]

references = sorted({target for _, target in model["relocations"] if isinstance(target, str)} | {
    token[1:] for f in functions.values() for _, block in f["blocks"] for insn in block
    for token in (v for item in insn['args'] for v in (item if isinstance(item,list) else [item])
                  if isinstance(v, str) and v.startswith('@'))
    if insn["op"] != "call" or token != insn["args"][-1]
})
function_ids = {name: -100 - i for i, name in enumerate(references)}
indirect = sorted({
    swift_signature(insn["signature"], insn["type"])
    for f in functions.values() for _, block in f["blocks"] for insn in block
    if insn["op"] == "call" and not insn["args"][-1].startswith("@")
} | {(("Int64", "Int64"), "Int32")})  # qsort comparators also use dispatch
def dispatch_name(signature):
    args, result = signature
    return "dispatch_" + "_".join([*args, result])
def address(s):
    return str(function_ids[s])
def value(s, t=None):
    if s.startswith('%'): return var(s[1:])
    if s.startswith('@'): return address(s[1:])
    if s.startswith('&'): return "(tableBase + " + s[1:] + ")"
    if s.startswith('#'): return types[t] + "(bitPattern: " + s[1:] + ")"
    if t == '[4 x i32]' and s=='0': return 'SIMD4<Int32>.zero'
    if t == 'i1': return "false" if s=='0' else 'true'
    return s
def signature(name, f, visibility=''):
    args = ', '.join('_ '+var(n)+': '+types[t] for n,t in f['args'])
    return visibility+'func '+fn(name)+'('+args+') throws -> '+types[f['result']]
def unsigned(expr,t):
    return 'U'+types[t]+'(bitPattern: '+expr+')'

def emit(name, f):
    public = name.startswith(('vorbis_', 'ov_')) or name == '_book_unquantize'
    visibility = '@_spi(Port) public ' if public else ''
    lines = [signature(name, f, visibility)+' {']
    if name == 'vorbis_ftoi':
        return lines + ['    referenceRound(v_f)', '}']
    if name == 'vorbis_synthesis':
        table = next(i['args'][0] for _, block in f['blocks'] for i in block
                     if i['op'] == 'getelementptr' and i['args'][0].startswith('&'))
        return lines + [
            '    try synthesizePacket(v_vb, v_op, mappings: ' + value(table) + ')',
            '}',
            '',
            'func synthesizePacketWithReader(_ v_vb: Int64, _ v_op: Int64, _ reader: PacketBitReader?) throws -> Int32 {',
            '    try synthesizePacket(v_vb, v_op, mappings: ' + value(table) + ', preparedReader: reader)',
            '}',
        ]
    if name == 'vorbis_synthesis_pcmout':
        lines.append('    if v_pcm == 0, v_v >> 32 != 1 { return try pendingSynthesisSamples(v_v) }')
    if name == 'vorbis_synthesis_read':
        lines.append('    if v_v >> 32 != 1 { return try consumeSynthesisSamples(v_v, count: v_n) }')
    if name == 'vorbis_synthesis_blockin':
        lines.append('    if try advanceSteadySynthesis(v_v, block: v_vb) { return 0 }')
    if name == 'ov_read_filter':
        lines += [
            '    if v_word == 2, v_bigendianp == 0, v_filter == 0,',
            '       let packed = try readDirectPCM16(v_vf, output: v_buffer, byteLimit: v_length,',
            '                                       signed: v_sgned != 0, bitstream: v_bitstream) {',
            '        return packed',
            '    }',
        ]
    if name == 'vorbis_book_init_decode':
        lines.append('    if let result = try initializeDecodingCodebook(v_c, v_s) { return result }')
    if name == 'vorbis_lpc_from_data':
        lines.append('    if let result = try fitLinearPrediction(v_data, v_lpci, count: v_n, order: v_m) { return result }')
    if name == 'vorbis_lpc_predict':
        lines.append('    if try extrapolateLinearPrediction(v_coeff, v_prime, order: v_m, v_data, count: v_n) { return }')
    if name == '_ve_envelope_search':
        lines.append('    if let result = try checkedEnvelopeSearch(v_v) { return result }')
    if name == '_ve_envelope_clear':
        lines.append('    envelopeAmplitudePlans.removeValue(forKey: v_e)')
    if name == '_vp_psy_clear':
        lines.append('    noiseMaskPlans.removeValue(forKey: v_p)')
        lines.append('    toneMaskPlans.removeValue(forKey: v_p)')
    if name == 'vorbis_book_clear':
        lines.append('    residueEncodingBooks.removeValue(forKey: v_b)')
    if name == 'floor1_free_look':
        lines.extend(('    floorEncoders.removeValue(forKey: v_i)', '    floorDecoders.removeValue(forKey: v_i)'))
    if name == 'res0_free_look':
        lines.append('    residueDecodingPlans.removeValue(forKey: v_i)')
        lines.append('    residueForwardPaths.removeValue(forKey: v_i)')
    if name == 'res2_forward':
        lines.append('    if let result = try forwardInterleavedResidue(v_opb, v_vb, v_vl, v_in, v_nonzero, v_ch, v_partword) { return result }')
    blocks = dict(f['blocks'])
    if name == 'render_line':
        table = next(i['args'][0] for instrs in blocks.values() for i in instrs
                     if i['op'] == 'getelementptr' and i['args'][0].startswith('&'))
        return lines + ['    try renderFloorLine(v_n, v_x0, v_x1, v_y0, v_y1, v_d, ' + value(table) + ')', '}']
    ids = {b:i for i,b in enumerate(blocks)}
    origins, phis, shared, used = {}, {}, set(), set()
    writer_buffers = {
        '%' + i['id']: i['args'][0] for instrs in blocks.values() for i in instrs
        if name in ('vorbis_analysis_headerout', 'vorbis_commentheader_out')
        and i['op'] == 'getelementptr' and i['args'] == ['%opb', 16]
    }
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
    if name == 'mapping0_forward':
        lines.append('    var pendingNoise: (source: Int64, mask: [Float])?')
        lines.append('    var silentStereoSpectrum = false')
    if name == '_fetch_and_process_packet':
        lines.append('    var preparedReader: PacketBitReader?')
    spectrum_locals = {'add97', 'conv43', 'global_ampmax_1', 'inc', 'inc160',
                       'j_0', 'j_1', 'scale', 'temp', 'value225', 'value88'}
    for n in sorted(shared):
        if name == 'mapping0_forward' and ident(n) in spectrum_locals:
            continue
        if name == 'mapping0_inverse' and n == 'sub':
            continue
        t=origins[n][1]
        lines.append('    var '+var(n)+': '+types[t]+' = '+value('0',t))
    if any(i['op']=='alloca' for instrs in blocks.values() for i in instrs):
        lines += ['    var stack: [Int64] = []', '    defer { for allocation in stack { release(allocation) } }']
    preamble = list(lines)
    bodies, edges = {}, {}
    many=len(blocks)>1
    if many: lines += ['    var block = 0', '    while true {','        switch block {']
    indent = '            ' if many else '    '
    for b,instrs in blocks.items():
        if name == 'mapping0_forward' and b in ('for.cond65', 'for.body68', 'if.then',
                'for.inc', 'for.end', 'if.then102', 'if.end105', 'if.then110',
                'for.inc114', 'for.cond146', 'for.body150'):
            continue
        if name == '_fetch_and_process_packet' and b == 'if.then19':
            continue
        if many: lines.append('        case '+str(ids[b])+': // '+b)
        start = len(lines)
        if name == 'mapping0_forward' and b == 'for.end161':
            lines += [
                indent + 'if silentStereoSpectrum,',
                indent + '   try silentStereoFloorIsAbsent(v_value8, backend: v_value12, mapping: v_value53, submap: v_value250) {',
                indent + '    block = ' + str(ids['for.inc262']),
                indent + '    continue',
                indent + '}',
            ]
        if name == 'mapping0_forward' and b == 'for.cond':
            lines += [
                indent + 'let v_channels23: Int64 = try displaced(v_value6, 4)',
                indent + 'let v_value76: Int32 = try load(v_channels23, Int32.self)',
                indent + 'if v_i_0 == 0, v_value76 == 2,',
                indent + '   let peaks = try analyzeStereoChannels(v_vb, v_value12, v_value8, v_value16, v_call10, v_call, v_value44) {',
                indent + '    if peaks.left > v_global_ampmax_0 { v_global_ampmax_0 = peaks.left }',
                indent + '    if peaks.right > v_global_ampmax_0 { v_global_ampmax_0 = peaks.right }',
                indent + '    silentStereoSpectrum = peaks.silent',
                indent + '    v_i_0 = 2',
                indent + '    block = ' + str(ids['for.end115']),
                indent + '    continue',
                indent + '}',
                indent + 'let v_cmp: Bool = v_i_0 < v_value76',
                indent + 'if v_cmp {',
                indent + '    block = ' + str(ids['for.body']),
                indent + '    continue',
                indent + '}',
                indent + 'block = ' + str(ids['for.end115']),
                indent + 'continue',
            ]
            continue
        if name == 'mapping0_forward' and b == 'for.body':
            lines += [
                indent + 'let peak = try analyzeChannel(v_vb, v_value12, v_value8, v_value16, v_i_0, v_call10, v_call, v_value44)',
                indent + 'if peak > v_global_ampmax_0 { v_global_ampmax_0 = peak }',
                indent + 'v_i_0 &+= 1',
                indent + 'block = ' + str(ids['for.cond']),
                indent + 'continue',
            ]
            continue
        if name == '_fetch_and_process_packet' and b == 'if.then15':
            lines += [
                indent + 'let v_granulepos16: Int64 = try displaced(v_op_in_addr_1_op, 32)',
                indent + 'v_value49 = try load(v_granulepos16, Int64.self)',
                indent + 'let v_vb: Int64 = try displaced(v_vf, 720)',
                indent + 'let v_vd: Int64 = try displaced(v_vf, 576)',
                indent + 'let synthesis = try synthesizeFilePacket(state: v_vd, block: v_vb, packet: v_op_in_addr_1_op,',
                indent + '                                         preparedReader: preparedReader)',
                indent + 'if synthesis.pcmPending {',
                indent + '    v_retval_0 = -129',
                indent + '    block = ' + str(ids['return']),
                indent + '    continue',
                indent + '}',
                indent + 'if synthesis.status != 0 {',
                indent + '    v_op_in_addr_1 = 0',
                indent + '    block = ' + str(ids['while.body9']),
                indent + '    continue',
                indent + '}',
                indent + 'block = ' + str(ids['if.end23']),
                indent + 'continue',
            ]
            continue
        if name == 'mapping0_inverse' and b == 'for.end117':
            lines += [
                indent + 'try undoCoupling(v_vb, v_l, v_conv3, v_value5)',
                indent + 'v_i_4 = 0',
                indent + 'block = ' + str(ids['for.cond184']),
                indent + 'continue',
            ]
            continue
        if name == 'ov_read_filter' and b == 'if.end47':
            lines += [
                indent + 'if v_word == 1 || v_word == 2 {',
                indent + '    try packIntegerPCM(v_pcm, v_buffer, v_samples_0, v_conv26, v_word, v_sgned, v_bigendianp)',
                indent + '    block = ' + str(ids['if.end244']),
                indent + '    continue',
                indent + '}',
            ]
        if name == 'vorbis_synthesis_blockin' and b == 'for.cond':
            lines += [
                indent + 'try overlapSynthesis(v_v, v_vb, v_value7, v_value9, v__conv31, v_conv31_, v_conv, v_conv25, v_conv31)',
                indent + 'block = ' + str(ids['for.end247']),
                indent + 'continue',
            ]
            continue
        def jump(dest):
            if name == 'mapping0_forward' and b == 'for.body128':
                return ['block = ' + str(ids['for.end161']), 'continue']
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
            if name == '_fetch_and_process_packet' and b == 'while.body9' and i['id'] == 'call10':
                lines.extend([
                    indent + 'let packet = try fileSynthesisPacketOut(v_os, v_op_in_addr_1_op,',
                    indent + '                                         usesPrivateRecord: v_op_in_addr_1 == 0)',
                    indent + 'v_call10 = packet.status',
                    indent + 'preparedReader = packet.reader',
                ])
                continue
            if name == '_fetch_and_process_packet' and b == 'if.end23' and (
                    i['id'] in ('vd24', 'vb25')
                    or (op == 'call' and a[-1] == '@vorbis_synthesis_blockin')):
                continue
            x=i.get('from')
            args=[value(k,x) if isinstance(k,str) and not (op == 'call' and k == a[-1]) else k for k in a]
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
            if op=='unreachable': put('throw KernelFault.invalidReferenceState'); continue
            if op=='store':
                put('try store('+args[1]+', '+types[x]+'('+args[0]+'))'); continue
            if op=='alloca':
                if name == 'mapping0_forward' and i['id'] in ('scale', 'temp'):
                    continue
                put(('' if i['id'] in shared else 'let ')+var(i['id'])+' = try allocate(scaled(Int64('+args[0]+'), '+str(i['size'])+'))')
                put('stack.append('+var(i['id'])+')')
                continue
            elif op=='load':
                if a[0] in writer_buffers and t == 'p':
                    e='try port_oggpack_get_buffer('+value(writer_buffers[a[0]])+')'
                else: e='try load('+args[0]+', '+types[t]+'.self)'
            elif op=='getelementptr':
                if '%'+i['id'] in writer_buffers: continue
                offset = str(a[1])
                for index,scale in a[2:]:
                    offset='addOffset('+offset+', scaled(Int64('+value(index)+'), '+str(scale)+'))'
                e='try displaced('+args[0]+', '+offset+')'
            elif op=='call':
                target=a[-1]; params=i['signature']
                passed=[value(v,p) for v,p in zip(a,params)]
                if target.startswith('@'):
                    callee_name = target[1:]
                    callee = {
                        '_vp_couple_quantize_normalize': 'coupleQuantized',
                        'floor1_fit': 'fitFloor',
                        'floor1_encode': 'encodeFloorPacket',
                        '_2class': 'classifyInterleavedResidue',
                        'mdct_forward': 'mdctForward',
                        'mdct_backward': 'mdctBackward',
                        'bark_noise_hybridmp': 'barkNoiseMask',
                        '_vp_noisemask': 'estimateNoiseMask',
                        '_vp_tonemask': 'toneMask',
                        '_ve_amp': 'envelopeAmplitude',
                        '_make_words': 'makeCodewords',
                        '_vp_offset_and_mix': 'mixNoiseAndTone',
                    }.get(callee_name, fn(callee_name))
                    if name == 'mapping0_forward' and callee_name == '_vp_noisemask':
                        callee = 'estimateMappingNoise'
                        passed.extend(['block: v_vb', 'blockSize: v_value16', 'channels: v_i_0',
                                       'channel: v_i_1', 'tone: v_call123', 'pending: &pendingNoise'])
                    if callee_name == '_vp_couple_quantize_normalize':
                        tables = [insn['args'][0] for _, block in functions[callee_name]['blocks']
                                  for insn in block if insn['op'] == 'getelementptr'
                                  and insn['args'][0].startswith('&')]
                        passed.append(value(tables[-1]))
                        passed.append('setup: v_value8')
                    if callee_name == 'qsort' and a[-2] == '@apsort':
                        callee = 'sortAmplitudePointers'
                        passed = passed[:2]
                else:
                    callee=dispatch_name(swift_signature(params,t))
                    passed.insert(0,value(target))
                e='try '+callee+'('+', '.join(passed)+')'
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
            elif op in ('sdiv','srem'): e='try signedDivision('+', '.join(args)+', remainder: '+str(op=='srem').lower()+')'
            elif op in operators: e= (' '+operators[op]+' ').join(args)
            elif op=='lshr':
                e=types[t]+'(bitPattern: '+unsigned(args[0],t)+' >> '+args[1]+')'
            elif op=='udiv':
                e='try '+types[t]+'(bitPattern: signedDivision('+unsigned(args[0],t)+', '+unsigned(args[1],t)+', remainder: false))'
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
            if name == 'mapping0_inverse' and b == 'entry' and i['id'] == 'conv3':
                put('if try synthesizeCheckedMapping(v_vb, v_l, v_conv3, v_value5, v_value7, v_value9) {')
                put('    return 0')
                put('}')
        if b not in bodies:
            bodies[b] = [line[len(indent):] for line in lines[start:]]
    if many and name not in ('vorbis_synthesis_blockin', 'mapping0_forward', 'mapping0_inverse',
                             'ov_read_filter', '_fetch_and_process_packet'):
        try:
            flow = structured(blocks, bodies, lambda b,t: edges[b,t], value)
            return preamble + flow + ['}']
        except ExplicitFlow:
            pass
    if many: lines+=['        default: throw KernelFault.invalidReferenceState','        }','    }']
    return lines+['}']

def flatten(seq):
    for it in seq:
        if isinstance(it,list): yield from flatten(it)
        else: yield it

operators={'add':'&+','sub':'&-','mul':'&*','fadd':'+','fsub':'-','fmul':'*','fdiv':'/','and':'&','or':'|','xor':'^','ashr':'>>','shl':'<<'}
units = json.loads((Path(sys.argv[1]).parent/'units.json').read_text())
all_code = collections.defaultdict(list)
for name,f in functions.items():
    if not f['blocks']: continue
    # O0 emits a separate copy of a few static inline functions in each unit.
    if name.startswith('vorbis_ftoi.') and len(f['args'])==1:
        code=[signature(name,f)+' { referenceRound('+var(f['args'][0][0])+') }']
    else: code=emit(name,f)
    if name=='vorbis_synthesis_headerin':
        code[0] = code[0].replace('@_spi(Port) public ', '').replace('port_vorbis_synthesis_headerin(', 'parseHeader(')
    unit = units.get(name, units.get(re.sub(r'\.\d+$', '', name), 'Helpers'))
    all_code[unit].extend(code+[''])
data_relocs=bytearray()
func_relocs=[]
for off,target in model['relocations']:
    if isinstance(target,int): data_relocs+=struct.pack('<II',off,target)
    else: func_relocs.append(f"    ({off}, {address(target)}),")
for unit, lines in all_code.items():
    (generated / (unit.capitalize() + '.swift')).write_text(
        header + '// Reference unit: lib/' + unit + '.c\n'
        + 'extension Kernel {\n' + '\n'.join('    ' + line if line else '' for line in lines).rstrip()
        + '\n}\n')
(tables / 'Relocations.bin').write_bytes(data_relocs)

callbacks = {
    (("Int64", "Int64", "Int64", "Int64"), "Int64"): [(-1, "port_fread")],
    (("Int64", "Int64", "Int32"), "Int32"): [(-2, "port_fseek")],
    (("Int64",), "Int32"): [(-3, "port_fclose")],
    (("Int64",), "Int64"): [(-4, "port_ftell")],
    (("Int64", "Int64", "Int64", "Int64"), "Void"): [(-5, "filterSamples")],
}
dispatch = [header.rstrip(), 'let functionRelocations: [(Int, Int64)] = [', *func_relocs, ']',
            '', 'extension Kernel {']
for sig in indirect:
    args, result = sig
    params = [f'_ a{i}: {kind}' for i,kind in enumerate(args)]
    actual = ', '.join(f'a{i}' for i in range(len(args)))
    dispatch.append(f'    func {dispatch_name(sig)}(_ function: Int64, {", ".join(params)}) throws -> {result} {{')
    dispatch.append('        switch function {')
    for name, identifier in function_ids.items():
        f = functions[name]
        if swift_signature([t for _,t in f['args']], f['result']) == sig:
            callee = {
                'res1_inverse': 'inversePlanarResidue',
                'res2_inverse': 'inverseInterleavedResidue',
                'floor1_inverse1': 'decodeFloorPacket',
                'floor1_inverse2': 'applyDecodedFloor',
                '_encodepart': 'encodeResiduePartition',
            }.get(name, fn(name))
            dispatch.append(f'        case {identifier}: return try {callee}({actual})')
    for identifier, callee in callbacks.get(sig, []):
        dispatch.append(f'        case {identifier}: return try {callee}({actual})')
    dispatch.extend(['        default: throw KernelFault.invalidDispatch', '        }', '    }', ''])
dispatch.append('}')
(generated / 'FunctionTable.swift').write_text('\n'.join(dispatch) + '\n')
