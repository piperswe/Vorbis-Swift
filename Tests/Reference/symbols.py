"""Compare the three original public headers with the library export table."""
from pathlib import Path
import re
import subprocess
import sys

headers, library = Path(sys.argv[1]), sys.argv[2]
expected = set()
for path in headers.glob('*.h'):
    source = re.sub(r'/\*.*?\*/', '', path.read_text(), flags=re.S)
    expected.update(re.findall(r'^extern\s+(?!")([\w\s*]+?\b((?:ov_|vorbis_)\w+))\s*\(', source, re.M))
names = {name for _, name in expected}
if library == '--dump':
    actual = {line.split()[-1] for line in Path(sys.argv[3]).read_text().splitlines() if line.split()}
elif sys.platform == 'darwin':
    output = subprocess.check_output(['nm','-gU',library], text=True)
    actual = {line.split()[-1].removeprefix('_') for line in output.splitlines() if line.split()}
else:
    output = subprocess.check_output(['nm','-D','--defined-only',library], text=True)
    actual = {line.split()[-1] for line in output.splitlines() if line.split()}
if names - actual or len(names) != 78:
    sys.exit(f'Expected 78 declarations, found {len(names)}. Missing exports: {sorted(names - actual)}')
print('All 78 public header functions are exported.')
