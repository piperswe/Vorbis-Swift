"""Write a small original Floor 0 / Residue 0 conformance stream.

Each 64-sample block has LSP angles 1 and 2, with a nonzero residue in
all 32 bins. The ordered vector book and sparse phrasebook both have a
single used entry. Run fixture.c's decoder to produce the independent PCM.
"""
import struct
import sys
from pathlib import Path

class Bits:
    def __init__(self):
        self.bits = []
    def write(self, value, width):
        self.bits.extend((value >> i) & 1 for i in range(width))
    def finish(self):
        out = bytearray((len(self.bits) + 7) // 8)
        for i, bit in enumerate(self.bits):
            out[i // 8] |= bit << (i % 8)
        return bytes(out)

def setup():
    b = Bits()
    w = b.write
    w(1, 8)  # two books
    for ordered in (True, False):
        w(0x564342, 24); w(1, 16); w(1 if ordered else 2, 24)
        w(ordered, 1)
        if ordered:
            w(0, 5); w(1, 1)
            w(1, 4); w(0x60100000, 32); w(0x60100000, 32)
            w(0, 4); w(0, 1); w(0, 1)
        else:
            w(1, 1); w(1, 1); w(0, 5); w(0, 1); w(0, 4)
    w(0, 6); w(0, 16)  # time backend
    w(0, 6); w(0, 16)  # floor type 0
    w(2, 8); w(8000, 16); w(32, 16); w(6, 6); w(60, 8); w(0, 4); w(0, 8)
    w(0, 6); w(0, 16)  # residue type 0
    w(0, 24); w(32, 24); w(0, 24); w(0, 6); w(1, 8)
    w(1, 3); w(0, 1); w(0, 8)
    w(0, 6); w(0, 16); w(0, 1); w(0, 1); w(0, 2)  # mapping
    w(0, 8); w(0, 8); w(0, 8)
    w(0, 6); w(0, 1); w(0, 16); w(0, 16); w(0, 8); w(1, 1)
    return b'\x05vorbis' + b.finish()

def page(packet, number, flags, granule):
    # Each of the deliberately small packets occupies its own page.
    assert len(packet) < 255
    data = bytearray(struct.pack('<4sBBqIIIBB', b'OggS', 0, flags, granule, 42, number, 0, 1, len(packet)) + packet)
    crc = 0
    for byte in data:
        crc ^= byte << 24
        for _ in range(8):
            crc = ((crc << 1) ^ (0x04c11db7 if crc >> 31 else 0)) & 0xffffffff
    struct.pack_into('<I', data, 22, crc)
    return data

def main(directory):
    ident = b'\x01vorbis' + struct.pack('<IBIiiiBB', 0, 1, 8000, 0, 0, 0, 0x66, 1)
    comment = b'\x03vorbis' + struct.pack('<I', 4) + b'test' + struct.pack('<IB', 0, 1)
    audio = Bits()
    audio.write(0, 1); audio.write(32, 6); audio.write(0, 1); audio.write(0, 2)
    for _ in range(32):
        audio.write(0, 1); audio.write(0, 1)
    packets = [ident, comment, setup()] + [audio.finish()] * 4
    stream = bytearray()
    for i, packet in enumerate(packets):
        stream.extend(page(packet, i, 2 if i == 0 else 4 if i == 6 else 0, max(0, i - 3) * 32))
    (directory / 'floor0.ogg').write_bytes(stream)

if __name__ == '__main__':
    main(Path(sys.argv[1]))
