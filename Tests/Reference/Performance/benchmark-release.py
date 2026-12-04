import argparse
import math
import os
import random
import resource
import statistics
import struct
import subprocess
import time
import wave

def make_inputs(directory, seconds, upstream):
    os.makedirs(directory, exist_ok=True)
    rate = 44100
    rng = random.Random(42973)
    for name in ("tonal", "transient"):
        with wave.open(os.path.join(directory, name + ".wav"), "wb") as stream:
            stream.setparams((2, 2, rate, 0, "NONE", "not compressed"))
            raw = bytearray()
            for i in range(min(seconds, 12) * rate):
                t = i / rate
                note = (196, 247, 294, 330)[int(t * 2) % 4]
                fundamental = 0.24 * math.sin(math.tau * note * t)
                harmonics = 0.10 * math.sin(math.tau * note * 2 * t)
                bass = 0.19 * math.sin(math.tau * 73 * t)
                kick = 0.0
                cymbal = 0.0
                if name == "transient":
                    pulse = t % 0.25
                    kick = 0.35 * math.exp(-30 * pulse) * math.sin(math.tau * (72 - 70 * pulse) * pulse)
                    cymbal = 0.19 * math.exp(-76 * pulse) * rng.uniform(-1, 1)
                left = fundamental + harmonics + bass + kick + cymbal
                right = 0.7 * fundamental - harmonics + bass + kick - 0.8 * cymbal
                raw.extend(struct.pack("<hh", int(left * 32767), int(right * 32767)))
            for _ in range(max(1, seconds // 12)):
                stream.writeframesraw(raw)
        encoder = os.path.join(upstream, "encoder_example")
        with open(os.path.join(directory, name + ".wav"), "rb") as pcm, \
             open(os.path.join(directory, name + ".ogg"), "wb") as encoded:
            subprocess.run([encoder], stdin=pcm, stdout=encoded, stderr=subprocess.DEVNULL, check=True)

def time_run(executable, source):
    with open(source, "rb") as input_stream:
        before = resource.getrusage(resource.RUSAGE_CHILDREN)
        start = time.perf_counter()
        subprocess.run([executable], stdin=input_stream, stdout=subprocess.DEVNULL,
                       stderr=subprocess.DEVNULL, check=True)
        elapsed = time.perf_counter() - start
        after = resource.getrusage(resource.RUSAGE_CHILDREN)
        return (after.ru_utime - before.ru_utime + after.ru_stime - before.ru_stime, elapsed)

def main():
    suites = {"encoder_example": "wav", "decoder_example": "ogg", "vorbisfile_example": "ogg"}
    parser = argparse.ArgumentParser()
    parser.add_argument("inputs")
    parser.add_argument("builds", nargs="*", help="label=directory pairs")
    parser.add_argument("--rounds", default=7, type=int)
    parser.add_argument("--seconds", type=int, choices=(3, 12, 60), default=12,
                        help="length of the generated clips")
    parser.add_argument("--generate", action="store_true")
    parser.add_argument("--operation", action="append", choices=suites,
                        help="repeat to select specific examples")
    parser.add_argument("--clip", action="append", help="name of an existing WAV or Ogg file without its extension")
    args = parser.parse_args()
    if args.rounds < 1:
        parser.error("--rounds must be positive")
    entries = [entry.split("=", 1) for entry in args.builds]
    if any(len(entry) != 2 or not all(entry) for entry in entries):
        parser.error("use label=directory for each build")
    builds = dict(entries)
    if len(builds) != len(entries):
        parser.error("build labels must be unique")
    if args.generate:
        if "upstream" not in builds:
            parser.error("--generate requires an upstream=directory build")
        make_inputs(args.inputs, args.seconds, builds["upstream"])
    if not builds:
        parser.error("provide at least one build")
    random_order = random.Random(433)
    operations = args.operation or list(suites)
    for case in args.clip or ("tonal", "transient"):
        for example in operations:
            extension = suites[example]
            source = os.path.join(args.inputs, case + "." + extension)
            paths = {name: os.path.join(path, example) for name, path in builds.items()}
            for path in paths.values():
                time_run(path, source)
            samples = {label: [] for label in paths}
            for _ in range(args.rounds):
                order = list(paths)
                random_order.shuffle(order)
                for label in order:
                    samples[label].append(time_run(paths[label], source))
            for label, runs in samples.items():
                cpu, wall = map(list, zip(*runs))
                print(case, example, label, f"cpu={statistics.median(cpu):.6f}", f"wall={statistics.median(wall):.6f}",
                      " ".join(f"{elapsed:.6f}" for elapsed in cpu), flush=True)

if __name__ == "__main__":
    main()
