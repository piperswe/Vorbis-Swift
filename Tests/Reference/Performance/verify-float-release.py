"""Compare native decoded Float32 streams using the existing reference fixture."""

import argparse
import hashlib
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def digest_fixture(executable, inputs, clip):
    with subprocess.Popen([executable, clip], cwd=inputs, stdout=subprocess.PIPE,
                          stderr=subprocess.DEVNULL) as process:
        digest = hashlib.file_digest(process.stdout, "sha256").hexdigest()
        if process.wait():
            raise RuntimeError(f"Decoding {clip} with {executable} failed")
    if digest == hashlib.sha256().hexdigest():
        raise ValueError(f"Decoding {clip} with {executable} produced no PCM")
    return digest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("upstream", type=Path)
    parser.add_argument("candidate", type=Path)
    parser.add_argument("corpora", nargs="+", type=Path)
    parser.add_argument("--clip", action="append", help="name of an Ogg file without its extension")
    args = parser.parse_args()
    for corpus in args.corpora:
        with TemporaryDirectory(prefix="vorbis-float-parity-") as directory:
            workspace = Path(directory)
            for clip in args.clip or ("tonal", "transient"):
                (workspace / f"{clip}.ogg").symlink_to((corpus / f"{clip}.ogg").resolve())
                (workspace / f"{clip}.f32").symlink_to("/dev/stdout")
                expected = digest_fixture(args.upstream.resolve(), workspace, clip)
                actual = digest_fixture(args.candidate.resolve(), workspace, clip)
                if actual != expected:
                    raise ValueError(f"{corpus} {clip} Float32 PCM differs")
                print(corpus, clip, actual, flush=True)


if __name__ == "__main__":
    main()
