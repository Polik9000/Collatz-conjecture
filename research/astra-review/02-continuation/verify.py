"""Portable replay of the finite checks. No network. Use --full for GMP."""
import argparse
import difflib
import subprocess
from pathlib import Path
import sys

root=Path(__file__).resolve().parent
parser=argparse.ArgumentParser()
parser.add_argument('--full',action='store_true')
args=parser.parse_args()
jobs=[('cycles','check','check'),('cycles','cross','cross'),('cycles','witnesses','witnesses'),
      ('cycles','negatives','negatives'),
      ('defects','test','results'),('mergers','test','results'),
      ('visits','test','results'),('windows','test','results'),('windows','deeper','deeper')]
if args.full:
    jobs.append(('cycles','replay','rises'))
for folder,program,record in jobs:
    base=root/folder
    actual=subprocess.check_output([sys.executable,'-B',program+'.py'],cwd=base,text=True)
    expected=(base/(record+'.txt')).read_text()
    if actual!=expected:
        print(''.join(difflib.unified_diff(expected.splitlines(True),actual.splitlines(True))))
        raise SystemExit('mismatch in '+folder+'/'+program)
    print(folder+'/'+program+'.py matched',flush=True)
