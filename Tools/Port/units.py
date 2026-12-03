"""Name generated Swift files after the original codec translation units."""
import json
from pathlib import Path
import subprocess
import sys

work, llvm = map(Path, sys.argv[1:3])
units = {}
for source in sorted(work.glob('*.bc')):
    symbols = subprocess.check_output([str(llvm/'llvm-nm'), '--defined-only', '--format=posix', str(source)], text=True)
    for line in symbols.splitlines():
        words = line.split()
        if len(words) >= 2 and words[1].lower() == 't':
            symbol = words[0].removeprefix('_') if len(sys.argv) > 3 else words[0]
            units.setdefault(symbol, source.stem)
(work/'units.json').write_text(json.dumps(units, sort_keys=True))
