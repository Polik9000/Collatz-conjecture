"""Optional provenance audit. Read an existing checkout of Marshall at the pinned revision."""
from pathlib import Path
import json
import re
import subprocess
import sys
import check

PIN = "4c5dfafd793e408578ef41d1608aee876587e40d"


def pools(root):
    assert subprocess.check_output(['git','-C',root,'rev-parse','HEAD'],text=True).strip()==PIN
    assert not subprocess.check_output(['git','-C',root,'status','--porcelain','--untracked-files=no'])
    local = Path(__file__).resolve().parents[4]/'lean'/'MCycles'
    lean = root/'Collatz'
    core=set()
    for r, files in [(2,[lean/f'MCycleGrid{i}.lean' for i in (103,108,109,110,111)]),
                     (3,[lean/'MCycleGrid3_111.lean',local/'Grid3_113Def.lean',local/'Grid3_114Def.lean'])]:
        for f in files:
            literal = f.read_text().split('\ndef grid',1)[1].split(':=',1)[1].split('\n\n',1)[0]
            core.update((r,int(n),int(b)) for n,b in re.findall(r'\((\d+), (\d+)\)',literal))
    assert len(core)==118
    full = core.copy()
    for r,patterns in [(2,['target1a/chain/grid_own','target7_threerise/b2_extra',
                           'target7b_push/b2_new*','target13_m128/b2_new*']),
                       (3,['target7_threerise/grid3*','target7b_push/b3_new*','target13_m128/b3_new*']),
                       (4,['target11_fourrise/b4_grid_snapshot_le852'])]:
        for pattern in patterns:
            for f in (root/'computed').glob(pattern+'.json'):
                for n,v in json.loads(f.read_text()).items():
                    full.add((r,int(n),v[f'B{r}'] if isinstance(v,dict) else v))
    return {117:sorted(core),135:sorted(full)}


if __name__=='__main__':
    for m,pool in pools(Path(sys.argv[1])).items():
        grid=check.load(m)
        assert set(grid)<=set(pool)
        assert check.verify(m,pool,check.brackets())
        print(m,len(grid),'of',len(pool),'matched. Next M, full pool, same tests:',
              check.verify(m+1,pool,check.brackets()))
