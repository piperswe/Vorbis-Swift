"""Compare Float32 and PCM16 decoder output within an explicit tolerance."""

import argparse
from array import array
from contextlib import ExitStack
import math
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def compare(reference, candidate, source, workspace, sample_type, tolerance):
    total = differences = 0
    maximum = 0
    with ExitStack() as stack:
        processes = []
        for command in (reference, candidate):
            stream = stack.enter_context(source.open('rb')) if source else subprocess.DEVNULL
            processes.append(stack.enter_context(subprocess.Popen(
                command, stdin=stream, cwd=workspace, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL
            )))
        while True:
            expected, actual = (process.stdout.read(65536) for process in processes)
            width = array(sample_type).itemsize
            if len(expected) != len(actual) or len(expected) % width:
                raise ValueError(f'PCM lengths differ or contain a partial sample for {reference}')
            if not expected:
                break
            total += len(expected) // width
            if expected == actual and sample_type == 'h':
                continue
            for left, right in zip(array(sample_type, expected), array(sample_type, actual)):
                difference = abs(left - right)
                if not math.isfinite(difference) or difference > tolerance:
                    raise ValueError(f'PCM samples differ by {difference} for {reference}')
                maximum = max(maximum, difference)
                differences += difference != 0
        if any(process.wait() != 0 for process in processes) or total == 0:
            raise RuntimeError(f'Decoder failed or produced no PCM for {reference}')
    return total, differences, maximum


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('upstream_fixture', 'candidate_fixture', 'upstream_examples', 'candidate_examples'):
        parser.add_argument(name, type=lambda value: Path(value).resolve())
    parser.add_argument('corpus', type=Path)
    parser.add_argument('--clip', action='append', help='name of an Ogg file without its extension')
    parser.add_argument('--float-tolerance', type=float, required=True)
    parser.add_argument('--int16-tolerance', type=int, required=True)
    args = parser.parse_args()
    if not math.isfinite(args.float_tolerance) or min(args.float_tolerance, args.int16_tolerance) < 0:
        parser.error('tolerances must be finite and nonnegative')

    for clip in args.clip or ('tonal', 'transient'):
        source = (args.corpus / f'{clip}.ogg').resolve()
        with TemporaryDirectory(prefix='vorbis-decoder-tolerance-') as directory:
            workspace = Path(directory)
            (workspace / f'{clip}.ogg').symlink_to(source)
            (workspace / f'{clip}.f32').symlink_to('/dev/stdout')
            measurements = compare([args.upstream_fixture, clip], [args.candidate_fixture, clip],
                                   None, workspace, 'f', args.float_tolerance)
        print(clip, 'Float32', *measurements, flush=True)
        for decoder in ('decoder_example', 'vorbisfile_example'):
            measurements = compare([args.upstream_examples / decoder], [args.candidate_examples / decoder],
                                   source, None, 'h', args.int16_tolerance)
            print(clip, decoder, *measurements, flush=True)


if __name__ == '__main__':
    main()
