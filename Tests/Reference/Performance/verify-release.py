"""Compare encoded Vorbis packets and both decoded PCM paths."""

import argparse
import hashlib
from itertools import zip_longest
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def packets(path):
    packet = bytearray()
    with path.open("rb") as stream:
        while header := stream.read(27):
            if len(header) != 27 or header[:4] != b"OggS":
                raise ValueError(f"Invalid Ogg page in {path}")
            lacing = stream.read(header[26])
            if len(lacing) != header[26]:
                raise ValueError(f"Truncated Ogg lacing table in {path}")
            for length in lacing:
                segment = stream.read(length)
                if len(segment) != length:
                    raise ValueError(f"Truncated Ogg packet in {path}")
                packet.extend(segment)
                if length < 255:
                    yield bytes(packet)
                    packet.clear()
        if packet:
            raise ValueError(f"Unterminated Ogg packet in {path}")


def compare_packets(reference, result):
    count = 0
    for count, (expected, actual) in enumerate(zip_longest(packets(reference), packets(result)), 1):
        if expected != actual:
            raise ValueError(f"Ogg packet {count} differs between {reference} and {result}")
    return count


def pcm_digest(program, ogg):
    with ogg.open("rb") as source:
        with subprocess.Popen([program], stdin=source, stdout=subprocess.PIPE,
                              stderr=subprocess.DEVNULL) as process:
            digest = hashlib.file_digest(process.stdout, "sha256").hexdigest()
            if process.wait():
                raise RuntimeError(f"Decoding {ogg} with {program} failed")
    return digest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("inputs", "upstream", "candidate"):
        parser.add_argument(name, type=Path)
    operation = parser.add_mutually_exclusive_group()
    operation.add_argument("--decode-only", action="store_true", help="compare PCM from existing Ogg files")
    operation.add_argument("--encode-only", action="store_true", help="compare encoded packet payloads")
    parser.add_argument("--clip", action="append", help="name of an existing Ogg file without its extension")
    args = parser.parse_args()
    with TemporaryDirectory(prefix="vorbis-release-parity-") as directory:
        for name in args.clip or ("tonal", "transient"):
            reference = args.inputs / f"{name}.ogg"
            if not args.decode_only:
                candidate = Path(directory) / f"{name}.ogg"
                with (args.inputs / f"{name}.wav").open("rb") as source, candidate.open("wb") as result:
                    subprocess.run([args.candidate / "encoder_example"], stdin=source, stdout=result,
                                   stderr=subprocess.DEVNULL, check=True)
                print(name, compare_packets(reference, candidate), "matching packets", flush=True)
            if args.encode_only:
                continue
            for decoder in ("decoder_example", "vorbisfile_example"):
                expected = pcm_digest(args.upstream / decoder, reference)
                actual = pcm_digest(args.candidate / decoder, reference)
                if expected == hashlib.sha256().hexdigest():
                    raise ValueError(f"{name} {decoder} decoded an empty PCM stream from Xiph")
                if expected != actual:
                    raise ValueError(f"{name} {decoder} PCM differs from Xiph")
                print(name, decoder, actual, flush=True)


if __name__ == "__main__":
    main()
