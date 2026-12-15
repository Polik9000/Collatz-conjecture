"""Phase 5.46: extract the kernel times of the SMJ46 benchmark from the `lean-dev.yml` log.

    python3 results/phase5.46/parse_log.py [LOG]      (default: results/phase5.46/ci_run_49535065544_dev.log)

Input: the "Run lean/dev/*.lean" step of a lean-dev run (timestamps cut), as saved in this directory.
Output: results/phase5.46/ci_results.json and a table on stdout.

What counts as evidence.  A theorem is *kernel-checked in the log* only if the log shows its `#print axioms`
line ("'SMJ46.<name>' depends on axioms: ..." or "... does not depend on any axioms"); the line exists only if the
declaration was added to the environment, i.e. `decide +kernel` succeeded.  Its kernel time is the profiler line
"type checking took X" that immediately precedes the line "tactic execution of Lean.Parser.Tactic.decide took"
of the same theorem (the auxiliary lemma that `decide +kernel` sends to the kernel).  `lean-dev.yml` keeps only
the last 60 lines of each file's output (`tail -60`), so the theorems near the top of a file are cut off; they are
reported as "not in log" (ran, but neither success nor time is visible).  The per-file "cumulative profiling
times: type checking" line covers every declaration of the file, including the cut ones.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def secs(s):
    m = re.match(r"([\d.]+)(ms|s)$", s)
    v = float(m.group(1))
    return v / 1000 if m.group(2) == "ms" else v


def wall(s):
    parts = [float(x) for x in s.split(":")]
    t = 0.0
    for x in parts:
        t = t * 60 + x
    return t


def parse(text):
    files = {}
    cur = None
    for line in text.splitlines():
        line = line.rstrip("\n")
        m = re.match(r"=== dev/(\S+)", line)
        if m:
            cur = files.setdefault(m.group(1), dict(lines=[], theorems={}, wall=None, rss_kb=None, cum_tc=None))
            continue
        if cur is None:
            continue
        cur["lines"].append(line.strip())
    for f in files.values():
        L = f["lines"]
        for i, s in enumerate(L):
            m = re.match(r"'SMJ46\.(\w+)' (depends on axioms: \[(.*)\]|does not depend on any axioms)", s)
            if m:
                name = m.group(1)
                ax = m.group(3).split(", ") if m.group(3) else []
                t = None
                for j in range(i - 1, -1, -1):
                    if L[j].startswith("tactic execution of Lean.Parser.Tactic.decide took"):
                        if j > 0 and L[j - 1].startswith("type checking took"):
                            t = secs(L[j - 1].split("took ")[1])
                        break
                    if L[j].startswith("'SMJ46."):
                        break
                f["theorems"][name] = dict(kernel_s=t, axioms=ax)
            m = re.match(r"Elapsed \(wall clock\) time \(h:mm:ss or m:ss\): (\S+)", s)
            if m:
                f["wall"] = wall(m.group(1))
            m = re.match(r"Maximum resident set size \(kbytes\): (\d+)", s)
            if m:
                f["rss_kb"] = int(m.group(1))
            m = re.match(r"type checking ([\d.]+(?:ms|s))$", s)
            if m and i > 0 and any(x.startswith("cumulative profiling") for x in L[max(0, i - 12):i]):
                f["cum_tc"] = secs(m.group(1))
        f["errors"] = [s for s in L if re.search(r"\berror\b", s)]
        del f["lines"]
    return files


def main():
    log = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "ci_run_49535065544_dev.log")
    files = parse(open(log).read())
    exp = json.load(open(os.path.join(HERE, "expected.json")))
    rows = []
    for t in exp["theorems"]:
        f = files.get(t["file"], {})
        got = f.get("theorems", {}).get(t["name"])
        rows.append(dict(name=t["name"], file=t["file"], kind=t["kind"], n=t.get("n"), W=t.get("W"), N=t.get("N"),
                         status="kernel-checked (in log)" if got else "not in log (tail -60)",
                         kernel_s=got["kernel_s"] if got else None, axioms=got["axioms"] if got else None))
    out = dict(log=os.path.basename(log), files={k: {x: v[x] for x in ("wall", "rss_kb", "cum_tc", "errors")}
                                                  for k, v in files.items()}, theorems=rows)
    with open(os.path.join(HERE, "ci_results.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    print("| theorem | n | W | status | kernel s |")
    print("|---|---|---|---|---|")
    for r in rows:
        print("| %s | %s | %s | %s | %s |" % (r["name"], r["n"], r["W"] or "", r["status"],
                                              "" if r["kernel_s"] is None else "%.4g" % r["kernel_s"]))
    print()
    print("| file | wall s | max RSS MB | cumulative type checking s | errors in log |")
    print("|---|---|---|---|---|")
    for k, v in files.items():
        print("| %s | %s | %s | %s | %d |" % (k, v["wall"], None if v["rss_kb"] is None else round(v["rss_kb"] / 1024),
                                             v["cum_tc"], len(v["errors"])))
    n_ok = sum(1 for r in rows if r["kernel_s"] is not None)
    print("\n%d of %d theorems kernel-checked with time in the log" % (n_ok, len(rows)))


if __name__ == "__main__":
    main()
