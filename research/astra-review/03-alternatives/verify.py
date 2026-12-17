"""Run from any directory. --write regenerates the JSON instead of comparing."""
import argparse
import hashlib
import json
from pathlib import Path
import cycles
import experiments

ROOT = Path(__file__).resolve().parent


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit('Remove -O / PYTHONOPTIMIZE to enable assertions')
    digest = hashlib.sha256((ROOT/'PHASE-A.md').read_bytes()).hexdigest()
    assert digest == (ROOT/'PHASE-A.sha256').read_text().split()[0]
    data = dict(bounds=cycles.certificate(), cycles=cycles.controls(),
                pieces=experiments.controls_pieces(), heights=experiments.height_counts(),
                potential=experiments.timed())
    file = ROOT/'results.json'
    if args.write:
        file.write_text(json.dumps(data, sort_keys=True, indent=2)+'\n')
    elif json.loads(file.read_text()) != data:
        raise SystemExit('Saved results differ from recomputation')
    print('All exact finite checks passed.')


if __name__ == '__main__':
    main()
