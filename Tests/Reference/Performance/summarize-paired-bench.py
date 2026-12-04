#!/usr/bin/env python3
import argparse
import statistics
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument("files", type=Path, nargs="+")
parser.add_argument("--before", default="prior")
parser.add_argument("--after", default="selected")
parser.add_argument("--upstream", default="upstream")
args = parser.parse_args()

for path in args.files:
    groups = {}
    for record in path.read_text().splitlines():
        clip, operation, version, cpu, wall, *samples = record.split()
        group = groups.setdefault((clip, operation), {})
        group[version] = (float(cpu.split("=", 1)[1]), tuple(map(float, samples)))
    print(path.name)
    for (clip, operation), group in groups.items():
        if not {args.before, args.after, args.upstream} <= group.keys():
            continue
        upstream, _ = group[args.upstream]
        before, old_rounds = group[args.before]
        after, new_rounds = group[args.after]
        pairs = tuple(zip(old_rounds, new_rounds, strict=True))
        faster_rounds = sum(current < baseline for baseline, current in pairs)
        paired_change = 100 * (statistics.median(current / baseline for baseline, current in pairs) - 1)
        print(f"{clip:10} {operation:22} {1000 * upstream:8.2f} {1000 * before:8.2f} {1000 * after:8.2f}"
              f"  {paired_change:+5.1f}% paired  {faster_rounds}/{len(pairs)} faster  {after / upstream:.2f}x Xiph")
