"""Time the shared reference program's Float32 file decoder."""

import argparse
from pathlib import Path
import random
import resource
import statistics
import subprocess
from tempfile import TemporaryDirectory
import time


def elapsed(program, workspace, clip):
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.perf_counter()
    subprocess.run([program, clip], cwd=workspace, stdout=subprocess.DEVNULL,
                   stderr=subprocess.DEVNULL, check=True)
    wall = time.perf_counter() - start
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    cpu = after.ru_utime - before.ru_utime + after.ru_stime - before.ru_stime
    return cpu, wall


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("programs", nargs="+", metavar="LABEL=PROGRAM")
    parser.add_argument("--rounds", type=int, default=9)
    parser.add_argument("--clip", action="append")
    args = parser.parse_args()
    if args.rounds < 1:
        parser.error("--rounds must be positive")
    programs = {}
    for entry in args.programs:
        label, sep, path = entry.partition("=")
        if not sep or not label or not path or label in programs:
            parser.error("provide unique labels and paths")
        programs[label] = Path(path).resolve(strict=True)

    order = random.Random(433)
    with TemporaryDirectory(prefix="vorbis-float-benchmark-") as directory:
        workspace = Path(directory)
        for clip in args.clip or ("tonal", "transient"):
            (workspace / f"{clip}.ogg").symlink_to((args.inputs / f"{clip}.ogg").resolve(strict=True))
            (workspace / f"{clip}.f32").symlink_to("/dev/null")
            for program in programs.values():
                elapsed(program, workspace, clip)
            timings = {label: [] for label in programs}
            for _ in range(args.rounds):
                labels = list(programs)
                order.shuffle(labels)
                for label in labels:
                    timings[label].append(elapsed(programs[label], workspace, clip))
            for label, samples in timings.items():
                cpu, wall = zip(*samples, strict=True)
                print(clip, "ov_read_float", label,
                      f"cpu={statistics.median(cpu):.6f}", f"wall={statistics.median(wall):.6f}",
                      *(f"{duration:.6f}" for duration in cpu), flush=True)


if __name__ == "__main__":
    main()
