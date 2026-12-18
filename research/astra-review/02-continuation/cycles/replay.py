"""Recompute 21 core and two extra input bounds. Run in cycles/. Requires GCC and GMP."""
import concurrent.futures
import json
import subprocess
import tempfile
from pathlib import Path

def run(row):
    return subprocess.check_output([exe,*map(str,row)],text=True).strip()

with tempfile.TemporaryDirectory() as tmp:
    exe=tmp+'/rises'
    subprocess.run(['g++','-Wall','-O3','-std=c++17','rises.cpp','-lgmpxx','-lgmp','-o',exe],check=True)
    tests=json.loads(Path('tables.json').read_text())['117']
    for n in range(2,18):
        def total(x,r):
            k=0
            for _ in range(r):
                while x%2:
                    x=(3*x+1)//2
                    k+=1
                while x%2==0:
                    x//=2
            return k
        for r in (2,3):
            b=max(total(x,r) for x in range(1,2**n,2))
            if f'max_tested={b} ' not in run([r,n,b]):
                raise ValueError((r,n,b))
    print("32 brute-force maxima matched",flush=True)
    with concurrent.futures.ThreadPoolExecutor(5) as pool:
        for line in pool.map(run,sorted(tests,key=lambda x:-x[1])):
            if int(line.split()[2])!=int(line.split()[3].split("=")[1]):
                raise ValueError(line)
            print(line,flush=True)
    # These are upper tests only. A surviving value proves attainability,
    # while the universal upper conclusion uses the filter coverage proof.
    for n in (3499,5582):
        print(run([3,n,n+40]),flush=True)
