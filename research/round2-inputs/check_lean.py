#!/usr/bin/env python3
"""Kontrola zdrojů, sestavení závislostí Inputs.lean a cílený kernel replay.

Python >= 3.10, bez stahování. Přípravu Lean a mathlib popisuje LEAN.md.
Pracujte ve vlastním výstupním adresáři. Cizí .olean nespouštějte.
"""
import argparse
import concurrent.futures as cf
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess

HERE = Path(__file__).resolve().parent
LEAN = "3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc"
MATH = "5450b53e5ddc75d46418fabb605edbf36bd0beb6"
LAKE = "71f9e393a23807b33a5369e8f45888debe0cb79e872188b8dfbe308175e6d90c"
ENV = "c3a623f8f06ec66824099ca3b4e40e5448533c0dfb0ce389cee70e52879dc28c"
ENERGY = "a8a9a4d0689840080a415dddb3d3e2d8e2e9a51c690b09791eae4cd492a74d0b"
ENV_LOG = "d51c6afb6168cf34f629cd1d1849cdf5c98067a30c6f60c5d311b74e4e9f39fe"
ENERGY_LOG = "6237b76e79ac588e19cfcb1be25ae09460e4f36c107fe22331b9e674d9d59786"
BASIN_LOG = "260930d45985dca3d8b7abe88fff1c8c73aa154893d5fa1476b5c76b0b70a79c"
CENSUS_LOG = "0d442ab3f21fe5ff9ec8e30a20e322a5fe058799d089f8e335d4744e1134a37c"
AXIOMS = {"Classical.choice", "Quot.sound", "propext"}
ADDITIONAL_REPLAYS = (
    "Erdos1135.Tao.Fourier.Prop114CanonicalAssembly",
    "Erdos1135.ND.Fourier.FixedTotalRawPolynomial",
    "CanonicalSyracLawBridge",
    "ActualUnconditionalGreen",
    "NativeActualClockException",
    "NaturalScalarPrefix",
    "ActualBasinPolynomialFloor",
    "CanonicalTracePolynomialFloor",
    "GammaFreeFirstHitCoefficient",
)


def require(test, label):
    if not test:
        raise RuntimeError(label)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path, expected):
    require(digest(path) == expected, f"Odlišný vstup {path}")
    return json.loads(path.read_bytes())


def inventory(upstream):
    env = upstream / "formal-stationary-envelope"
    energy = upstream / "formal-cylinder-energy"
    e = read(env / "source-manifest.json", ENV)
    f = read(energy / "bundle-manifest.json", ENERGY)
    r = read(env / "evidence/reference-replay/replay-record.json", ENV_LOG)
    s = read(energy / "recorded/replay-record.json", ENERGY_LOG)
    b = read(upstream / "verification/native-basin-rebuild.json", BASIN_LOG)
    c = read(upstream / "formal-periodic-census/recorded/replay-record.json", CENSUS_LOG)
    require(all(x["status"] == "PASS" for x in (r, s, b, c)), "Záznam upstream")
    require(b["mathlib_revision"] == MATH and b["mathlib_lake_manifest_sha256"] == LAKE, MATH)
    require(r["manifest_sha256"] == ENV and s["bundle_manifest_sha256"] == ENERGY, "Manifest")
    require(set(r["allowed_axioms"]) == AXIOMS, "Axiomy upstream")
    require(len(r["commands"]) == 3242 and all(x["exit_code"] == 0 for x in r["commands"]),
            "Referenční příkazy")
    files, imports, hashes = {}, {}, {}
    for manifest, base, results in ((e, env, r["results"]), (f, energy, s["builds"])):
        for name, row in manifest["modules"].items():
            require(name not in files, name)
            root = base / "source"
            src = root / (name.replace(".", "/") + ".lean")
            expected = row["sha256"] if base == env else row["source_sha256"]
            require(digest(src) == expected == results[name]["source_sha256"], str(src))
            if base == energy:
                require(f["files"]["source/" + src.name] == expected, name)
                require(results[name]["exit_code"] == s["kernel_replays"][name]["exit_code"] == 0,
                        name)
            files[name] = (src, root)
            imports[name] = set(row["imports"])
            hashes[name] = results[name]["object_sha256"]

    targets = re.findall(r"^import (\S+)", (HERE / "Inputs.lean").read_text(), re.M)
    needed = set()

    def visit(name):
        if name in needed:
            return
        if name not in files:
            require(name.startswith(("Mathlib.", "Lean.", "Std.")), name)
            return
        needed.add(name)
        for dep in imports[name]:
            visit(dep)

    for name in targets:
        visit(name)
    sizes = [len(needed.intersection(x["modules"])) for x in (e, f)]
    require(sizes == [1614, 8], sizes)
    require(set(ADDITIONAL_REPLAYS) <= needed, "Cíle kontroly jádrem")
    print(f"Manifesty a záznamy OK. Uzávěr {sizes[0]} + {sizes[1]} modulů.", flush=True)
    return files, {n: imports[n] & needed for n in needed}, hashes, targets


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--upstream", type=Path, required=True)
    parser.add_argument("--mathlib", type=Path, required=True)
    parser.add_argument("--lean-bin", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=3)
    parser.add_argument("--inspect", action="store_true", help="Jen vstupy a verze")
    parser.add_argument("--resume", action="store_true",
                        help="Ponechat jen již existující shodné objekty závislostí")
    args = parser.parse_args()
    require(args.jobs > 0, "jobs > 0")
    lean, math, out = (x.resolve() for x in (args.lean_bin, args.mathlib, args.out))
    modules, logs = out / "modules", out / "checks"
    files, deps, hashes, targets = inventory(args.upstream.resolve())
    lake = read(math / "lake-manifest.json", LAKE)
    if (math / ".git").exists():
        head = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=math, text=True)
        require(head.strip() == MATH, "Odlišná revize mathlib")
    libraries = [math / ".lake/build/lib/lean"]
    for row in lake["packages"]:
        p = math / ".lake/packages" / row["name"] / ".lake/build/lib/lean"
        if p.is_dir():
            libraries.append(p)
    env = os.environ.copy()
    env["PATH"] = str(lean) + os.pathsep + env["PATH"]
    env["LEAN_PATH"] = os.pathsep.join(map(str, [modules, *libraries]))
    version = subprocess.check_output([lean / "lean", "--version"], env=env, text=True)
    require(LEAN in version and "4.30.0-rc2" in version, version)
    print(version.strip(), flush=True)
    if args.inspect:
        return
    require(args.resume or not modules.exists() or not any(modules.iterdir()),
            "Použijte prázdný adresář nebo --resume")
    modules.mkdir(exist_ok=True, parents=True)
    logs.mkdir(exist_ok=True, parents=True)

    def obj(name):
        return modules / (name.replace(".", "/") + ".olean")

    def command(cmd, cwd, log):
        with log.open("wb") as stream:
            result = subprocess.run(cmd, env=env, cwd=cwd, stdout=stream, stderr=subprocess.STDOUT)
        require(result.returncode == 0, str(log))

    def build(name):
        dst = obj(name)
        dst.parent.mkdir(exist_ok=True, parents=True)
        src, root = files[name]
        command([lean / "lean", "-j1", "-DwarningAsError=true", "--root=" + str(root),
                 src, "-o", dst], root, logs / (name + ".log"))
        if name in hashes:
            require(digest(dst) == hashes[name], f"Odlišný objekt {name}")

    done = set()
    if args.resume:
        for name in deps:
            if obj(name).is_file():
                require(digest(obj(name)) == hashes[name], f"Odlišný objekt {name}")
                done.add(name)
    print(f"Shodné již sestavené objekty {len(done)}", flush=True)
    todo, busy = set(deps) - done, {}
    with cf.ThreadPoolExecutor(args.jobs) as pool:
        while todo or busy:
            ready = sorted(n for n in todo if deps[n] <= done)
            for name in ready[:args.jobs - len(busy)]:
                busy[pool.submit(build, name)] = name
                todo.remove(name)
            require(busy, "Cyklus v importech")
            for future in cf.wait(busy, return_when=cf.FIRST_COMPLETED)[0]:
                future.result()
                done.add(busy.pop(future))
                if len(done) % 25 == 0:
                    print(f"{len(done)}/{len(deps)}", flush=True)

    print(f"Shodné objekty celkem {len(done)}", flush=True)
    inventory_text = "".join(f"{hashes[n]}  {n}\n" for n in sorted(done))
    fingerprint = hashlib.sha256(inventory_text.encode()).hexdigest()
    evidence = [version.strip(), "mathlib " + MATH, "lake-manifest.json " + LAKE,
                f"Shodné objekty závislostí {len(done)}", "SHA-256 seznamu " + fingerprint,
                "lean -j1 -DwarningAsError=true"]
    for name in ("Window", "Inputs"):
        source = HERE / (name + ".lean")
        files[name] = (source, HERE)
        build(name)
        log = logs / (name + ".log")
        report = log.read_text()
        rows = re.findall(r"depends on axioms:\s*\[([^\]]*)\]", report)
        count = source.read_text().count("#print axioms ")
        require(len(rows) == count > 0, f"Neúplný výpis axiomů {name}")
        for row in rows:
            require({x.strip() for x in row.split(",")} <= AXIOMS, row)
        evidence.extend(["", f"{name}.lean {digest(source)}", f"{name}.olean {digest(obj(name))}",
                         report.rstrip()])
        print(f"Výpisy axiomů OK ({count}). Výstup je v {log}", flush=True)
    evidence.extend(["", "leanchecker --verbose"])
    for name in ["Window", "Inputs", *targets, *ADDITIONAL_REPLAYS]:
        log = logs / (name + ".replay.log")
        command([lean / "leanchecker", "--verbose", name], out, log)
        require(f"replaying {name}" in log.read_text().splitlines(), str(log))
        evidence.append(log.read_text().strip())
        print(f"Kernel replay OK {name}", flush=True)
    (logs / "lean-evidence.txt").write_text("\n".join(evidence) + "\n")


if __name__ == "__main__":
    main()
