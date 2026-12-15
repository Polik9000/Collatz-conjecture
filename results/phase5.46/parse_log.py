"""Phase 5.46: extract and validate the kernel evidence of the SMJ46 benchmark from a `lean-dev.yml` log.

    python3 results/phase5.46/parse_log.py                       # run 1: ci_run_49535065544_dev.log -> ci_results.json
    python3 results/phase5.46/parse_log.py --layout run2 LOG OUT # run 2 (one theorem per file) -> OUT

Input: the "Run lean/dev/*.lean" step of a lean-dev run (GitHub timestamps cut), as saved in this directory.
Exit code 0 = the log was read and every expected theorem has a status (also "not in log"); exit code 2 = the log
is missing, empty, or has no `=== dev/...` section at all (a corrupted or wrong file), and nothing is written.

What counts as evidence (status "kernel-checked (log)"), for each theorem of expected.json:
  * its `#print axioms` line ("'SMJ46.<name>' depends on axioms: [...]" or "... does not depend on any axioms")
    occurs exactly once in the whole log, and inside the section of the file that expected.json assigns to it
    (`file` for the run-1 layout, `file_split` for the run-2 layout).  The line exists only if `decide +kernel`
    succeeded and the declaration was added to the environment;
  * every axiom it names is in ALLOWED_AXIOMS (Lean's three standard axioms; anything else, e.g. sorryAx or
    Lean.ofReduceBool, is a failure, not "approved");
  * its kernel time is in the log: the profiler line "type checking took X" immediately before
    "tactic execution of Lean.Parser.Tactic.decide took" between the previous theorem's axioms line and its own
    (the auxiliary lemma that `decide +kernel` sends to the kernel);
  * the file section has no line with the word "error".
Other statuses: "not in log" (no axioms line: cut by `tail -60`, or the theorem failed, which the log cannot
distinguish), "duplicate", "wrong file", "axiom not allowed", "no kernel time", "file has errors".  Names
`SMJ46.*` in the log that expected.json does not list are reported under "unexpected".

Per file it records: wall clock and max RSS from /usr/bin/time (the workflow filters the "User time" and
"System time" lines, so they are absent), the profiler's cumulative "type checking" line, error lines, and, in
the run-2 layout, the CPU time of the Lean process read from /proc/self/stat by the file's last `#eval`
(user + system clock ticks, fields 14 and 15, at USER_HZ = 100).  Wall clock, kernel time and CPU time are kept
in separate fields and are never added to each other.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
USER_HZ = 100
OK = "kernel-checked (log)"


class LogError(Exception):
    pass


def secs(s):
    m = re.match(r"([\d.]+)(ms|s)$", s)
    if not m:
        return None
    v = float(m.group(1))
    return v / 1000 if m.group(2) == "ms" else v


def wall(s):
    t = 0.0
    for x in s.split(":"):
        t = t * 60 + float(x)
    return t


def proc_stat_cpu(line):
    """user + system CPU seconds from a /proc/<pid>/stat line (possibly printed in quotes by #eval)."""
    s = line.strip().strip('"')
    if ")" not in s:
        return None
    rest = s.rsplit(")", 1)[1].split()
    # rest[0] is field 3 (state); field k is rest[k - 3]
    try:
        ut, st = int(rest[14 - 3]), int(rest[15 - 3])
    except (IndexError, ValueError):
        return None
    return dict(user_s=ut / USER_HZ, sys_s=st / USER_HZ, cpu_s=(ut + st) / USER_HZ)


def parse(text):
    """Split the log into file sections and read each.  Raises LogError if there is no section."""
    files = {}
    order = []
    cur = None
    for line in text.splitlines():
        m = re.match(r"=== dev/(\S+)\s*$", line)
        if m:
            name = m.group(1)
            if name in files:
                raise LogError("file section %s appears twice" % name)
            cur = files[name] = dict(lines=[])
            order.append(name)
            continue
        if cur is not None:
            cur["lines"].append(line.strip())
    if not files:
        raise LogError("no '=== dev/...' section in the log")
    for name, f in files.items():
        L = f.pop("lines")
        f.update(decls=[], wall=None, rss_kb=None, cum_tc=None, cpu=None, n_lines=len(L))
        last_decl = -1
        for i, s in enumerate(L):
            m = re.match(r"'SMJ46\.(\w+)' (depends on axioms: \[(.*)\]|does not depend on any axioms)\s*$", s)
            if m:
                ax = [a.strip() for a in m.group(3).split(",")] if m.group(3) else []
                t = None
                for j in range(i - 1, last_decl, -1):
                    if L[j].startswith("tactic execution of Lean.Parser.Tactic.decide took"):
                        if j > 0 and L[j - 1].startswith("type checking took "):
                            t = secs(L[j - 1][len("type checking took "):])
                        break
                f["decls"].append(dict(name=m.group(1), axioms=ax, kernel_s=t))
                last_decl = i
                continue
            m = re.match(r"Elapsed \(wall clock\) time \(h:mm:ss or m:ss\): (\S+)$", s)
            if m:
                f["wall"] = wall(m.group(1))
            m = re.match(r"Maximum resident set size \(kbytes\): (\d+)$", s)
            if m:
                f["rss_kb"] = int(m.group(1))
            m = re.match(r"type checking ([\d.]+(?:ms|s))$", s)
            if m and any(x.startswith("cumulative profiling") for x in L[max(0, i - 12):i]):
                f["cum_tc"] = secs(m.group(1))
            if re.match(r'"?\d+ \(lean\) ', s):
                f["cpu"] = proc_stat_cpu(s)
        f["errors"] = [s for s in L if re.search(r"\berror\b", s, re.I)]
    return files, order


def evaluate(files, expected, layout):
    key = "file" if layout == "run1" else "file_split"
    seen = {}
    for fname, f in files.items():
        for d in f["decls"]:
            seen.setdefault(d["name"], []).append((fname, d))
    names = [t["name"] for t in expected["theorems"]]
    if len(set(names)) != len(names):
        raise LogError("expected.json lists a theorem twice")
    rows = []
    for t in expected["theorems"]:
        hits = seen.get(t["name"], [])
        exp_file = t[key]
        row = dict(name=t["name"], file=exp_file, kind=t["kind"], n=t.get("n"), W=t.get("W"), N=t.get("N"),
                   kernel_s=None, axioms=None)
        if not hits:
            row["status"] = "not in log"
        elif len(hits) > 1:
            row["status"] = "duplicate"
        else:
            fname, d = hits[0]
            row.update(axioms=d["axioms"], kernel_s=d["kernel_s"])
            if fname != exp_file:
                row["status"] = "wrong file"
            elif not set(d["axioms"]) <= ALLOWED_AXIOMS:
                row["status"] = "axiom not allowed"
            elif d["kernel_s"] is None:
                row["status"] = "no kernel time"
            elif files[fname]["errors"]:
                row["status"] = "file has errors"
            else:
                row["status"] = OK
        if row["status"] not in (OK, "file has errors"):
            row["kernel_s"] = None
        rows.append(row)
    unexpected = sorted(n for n in seen if n not in set(names))
    return rows, unexpected


def run(log, layout, out_path, expected_path=None):
    if not os.path.exists(log):
        raise LogError("log not found: %s" % log)
    text = open(log, encoding="utf-8", errors="replace").read()
    if not text.strip():
        raise LogError("log is empty: %s" % log)
    files, order = parse(text)
    expected = json.load(open(expected_path or os.path.join(HERE, "expected.json")))
    rows, unexpected = evaluate(files, expected, layout)
    out = dict(log=os.path.basename(log), layout=layout, allowed_axioms=sorted(ALLOWED_AXIOMS),
               files={k: {x: files[k][x] for x in ("wall", "rss_kb", "cum_tc", "cpu", "errors", "n_lines")}
                      for k in order},
               theorems=rows, unexpected=unexpected,
               summary=dict(expected=len(rows), checked=sum(r["status"] == OK for r in rows),
                            by_status={s: sum(r["status"] == s for r in rows) for s in sorted({r["status"] for r in rows})}))
    if out_path:
        with open(out_path, "w") as fh:
            json.dump(out, fh, indent=1)
    return out


def main(argv):
    layout = "run1"
    args = list(argv)
    if "--layout" in args:
        k = args.index("--layout")
        layout = args[k + 1] if k + 1 < len(args) else ""
        del args[k:k + 2]
    if layout not in ("run1", "run2"):
        print("parse_log: unknown layout %r" % layout, file=sys.stderr)
        return 2
    if layout == "run1":
        log = args[0] if args else os.path.join(HERE, "ci_run_49535065544_dev.log")
        out_path = args[1] if len(args) > 1 else os.path.join(HERE, "ci_results.json")
    else:
        if len(args) < 2:
            print("parse_log: run2 needs LOG and OUT", file=sys.stderr)
            return 2
        log, out_path = args[0], args[1]
    try:
        out = run(log, layout, out_path)
    except LogError as e:
        print("parse_log: %s" % e, file=sys.stderr)
        return 2
    print("| theorem | file | status | kernel s | axioms |")
    print("|---|---|---|---|---|")
    for r in out["theorems"]:
        print("| %s | %s | %s | %s | %s |" % (r["name"], r["file"], r["status"],
                                              "" if r["kernel_s"] is None else "%.4g" % r["kernel_s"],
                                              "" if r["axioms"] is None else (", ".join(r["axioms"]) or "none")))
    print()
    print("| file | wall s | max RSS MB | cumulative type checking s | CPU s (/proc) | error lines |")
    print("|---|---|---|---|---|---|")
    for k, v in out["files"].items():
        print("| %s | %s | %s | %s | %s | %d |" % (k, v["wall"], None if v["rss_kb"] is None else round(v["rss_kb"] / 1024),
                                                  v["cum_tc"], None if v["cpu"] is None else v["cpu"]["cpu_s"], len(v["errors"])))
    s = out["summary"]
    print("\n%d of %d theorems kernel-checked with time in the log; %s; unexpected names: %s"
          % (s["checked"], s["expected"], s["by_status"], out["unexpected"] or "none"))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
