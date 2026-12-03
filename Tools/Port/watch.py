"""Bridge the 32-bit Apple Watch C record layout to the shared Ogg primitives.

The codec itself is emitted for the actual device layout. Only libogg records
cross this bridge. The ordinary Swift API uses its owned LP64 records on every
architecture, independent of the layout selected by a native C caller.
"""
import base64
import textwrap

# Member order from libogg 1.3.6. p = pointer, l = C long, i = C int,
# q = int64_t, h = inline 282-byte working page header.
RECORDS = {
    'pack': ('oggpack_buffer', 'lippl'),
    'stream': ('ogg_stream_state', 'plllppllllhiiillqq'),
    'sync': ('ogg_sync_state', 'piiiiii'),
    'packet': ('ogg_packet', 'plllqq'),
    'page': ('ogg_page', 'plpl')
}

def support(out, model, wide, types, signature, fn, var, code, header, funcs, data, relocs):
    def write(name, lines):
        (out/name).write_text(header+'#if _pointerBitWidth(_32)\n'+'\n'.join(lines)+'\n#endif\n')
    for unit, lines in code.items():
        write('Watch'+unit.capitalize()+'.swift', lines)
    tables=['import Foundation']
    for name,blob in [('data',data),('relocations',relocs)]:
        tables+=['private let '+name+' = """']+textwrap.wrap(base64.b64encode(blob).decode(),120)+['"""']
    tables+=['let watchTableBase: Int32 = {',
             '    let bytes = Data(base64Encoded: data, options: .ignoreUnknownCharacters)!',
             '    let p = UnsafeMutableRawPointer.allocate(byteCount: bytes.count, alignment: 32)',
             '    bytes.copyBytes(to: p.assumingMemoryBound(to: UInt8.self), count: bytes.count)',
             '    let base = Int32(truncatingIfNeeded: Int(bitPattern: p))',
             '    Data(base64Encoded: relocations, options: .ignoreUnknownCharacters)!.withUnsafeBytes { slots in',
             '        for i in stride(from: 0, to: slots.count, by: 8) {',
             '            let off = slots.loadUnaligned(fromByteOffset: i, as: Int32.self)',
             '            let target = slots.loadUnaligned(fromByteOffset: i+4, as: Int32.self)',
             '            store(base &+ off, base &+ target)', '        }','    }']+funcs+['    return base','}()']
    write('Tables.swift',tables)

    runtime=['import Darwin',
             'func load<T>(_ p: Int32, _ t: T.Type) -> T { load(Int64(p), t) }',
             'func store<T>(_ p: Int32, _ value: T) { store(Int64(p), value) }',
             'func replacingLane(_ v: SIMD4<Int32>, _ i: Int, _ x: Int32) -> SIMD4<Int32> {',
             '    var result = v', '    result[i] = x', '    return result', '}']
    for kind,(struct,fields) in RECORDS.items():
        small = model['structures']['struct.'+struct]
        large = wide['structures']['struct.'+struct]
        assert len(fields)==len(large['offsets'])==len(small['offsets'])
        runtime+=['private func '+kind+'Record<T>(_ p: Int32, _ read: Bool, _ write: Bool,',
                  '    _ body: (Int64) -> T) -> T {','    if p == 0 { return body(0) }',
                  '    return withUnsafeTemporaryAllocation(byteCount: '+str(large['size'])+', alignment: 16) { storage in',
                  '        let base = address(storage.baseAddress)', '        if read {']
        reverse=[]
        for tag,lo,hi in zip(fields,small['offsets'],large['offsets']):
            a,b=f'p &+ {lo}',f'base + {hi}'
            if tag=='h': continue  # libvorbis only demuxes, never emits a page into os.header
            st='Int64' if tag=='q' else 'Int32'
            lt='Int32' if tag=='i' else 'Int64'
            runtime.append(f'            store({b}, {lt}(load({a}, {st}.self)))')
            reverse.append(f'            store({a}, {st}(truncatingIfNeeded: load({b}, {lt}.self)))')
        runtime+=['        } else { storage.initializeMemory(as: UInt8.self, repeating: 0) }',
                  '        let result = body(base)','        if write {']+reverse+['        }','        return result','    }','}']
    for name,f in model['functions'].items():
        if f['blocks']: continue
        if name.startswith('llvm.') and name.endswith('.f64') and name not in wide['functions']:
            other=name.split('.')[1]
        else: other={'__error':'__errno_location','\x01_fopen':'fopen'}.get(name,name)
        other=other.replace('.i32','.i64') if other.startswith('llvm.mem') else other
        original=wide['functions'][other]
        args=[var(n) for n,t in f['args']]
        mapped=[]
        for arg,(_,t),(_,w) in zip(args,f['args'],original['args']):
            mapped.append('Int64('+arg+')' if t=='p' or (t=='i32' and w=='i64') else arg)
        wrappers=[]
        if name.startswith('ogg'):
            if name.startswith('oggpack_'): wrappers=[(0,'pack',not name.endswith(('writeinit','readinit')),True)]
            elif name.startswith('ogg_page_'): wrappers=[(0,'page',True,False)]
            elif name.startswith('ogg_sync_'):
                wrappers=[(0,'sync',not name.endswith('_init'),True)]
                if name.endswith('_pageseek'): wrappers.append((1,'page',False,True))
            else:
                wrappers=[(0,'stream',not name.endswith('_init'),True)]
                if name.endswith('_pagein'): wrappers.append((1,'page',True,False))
                if name.endswith(('_packetout','_packetpeek')): wrappers.append((1,'packet',False,True))
        call='port_'+other.replace('.','_')
        runtime.append(signature(name,f)+' {')
        if name=='qsort':
            runtime+=['    typealias Compare = @convention(c) (UnsafeRawPointer?, UnsafeRawPointer?) -> Int32',
                      '    qsort(pointer(Int64('+args[0]+'))!, Int('+args[1]+'), Int('+args[2]+'),',
                      '          unsafeBitCast(Int('+args[3]+'), to: Compare.self))','}']
            continue
        indent='    '
        for i,kind,read,writeback in wrappers:
            runtime.append(indent+'return '+kind+'Record('+args[i]+', '+str(read).lower()+', '+str(writeback).lower()+') { record'+str(i)+' in')
            indent+='    ';mapped[i]='record'+str(i)
        expr=call+'('+', '.join(mapped)+')'
        if f['result']=='p' or (f['result']=='i32' and original['result']=='i64'):
            expr='Int32(truncatingIfNeeded: '+expr+')'
        runtime.append(indent+('return ' if f['result']!='v' else '')+expr)
        for _ in wrappers:
            indent=indent[:-4];runtime.append(indent+'}')
        runtime.append('}')
    write('Host.swift',runtime)
