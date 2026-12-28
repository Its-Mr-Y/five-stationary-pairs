"""Build the formal proof from Lean sources with bounded concurrency.

Run from lean/ after fetching the pinned dependencies:
    lake env python verify_all.py
    lake env python verify_all.py --jobs 2
    lake env python verify_all.py --target Upper
Only the default target Audit checks both proofs and runs the axiom audit.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from graphlib import TopologicalSorter
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import monotonic

ROOT = Path(__file__).resolve().parent
IMPORT = re.compile(r"^(?:public )?(?:meta )?import ([\w.]+)\s*$", re.MULTILINE)


def graph(target):
    files = {p.stem: p for p in ROOT.glob("*.lean")}
    if target not in files:
        raise SystemExit(f"Unknown Lean module {target}")
    needed = {}
    stack = [target]
    while stack:
        name = stack.pop()
        if name in needed:
            continue
        sources = IMPORT.findall(files[name].read_text(encoding="utf-8-sig"))
        local = {m for m in sources if m.split(".")[0] not in {"Lean", "Mathlib"}}
        if not local <= files.keys():
            raise SystemExit(f"Missing import in {name}: {local - files.keys()}")
        needed[name] = sorted(local)
        stack.extend(sorted(local))
    if target == "Audit":
        unseen = files.keys() - needed.keys() - {"RunFaces"}
        if unseen:
            raise SystemExit(f"Local modules outside the audit: {sorted(unseen)}")
    return needed


def compile_module(name, dest, env):
    start = monotonic()
    result = subprocess.run(
        ["lean", "-j1", "-o", str(dest / (name + ".olean")), str(ROOT / (name + ".lean"))],
        cwd=ROOT, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        encoding="utf-8", errors="replace", check=False,
    )
    return result, monotonic() - start


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--jobs", type=int, default=1, help="maximum simultaneous Lean processes")
    cli.add_argument("--target", default="Audit", help="local module to check, default Audit")
    cli.add_argument("--list", action="store_true", help="only list the source modules in build order")
    opts = cli.parse_args()
    if opts.jobs < 1:
        cli.error("--jobs must be positive")
    deps = graph(opts.target)
    order = TopologicalSorter(deps)
    if opts.list:
        print(*order.static_order(), sep="\n")
        return 0
    if not os.environ.get("LEAN_PATH"):
        cli.error("Run inside lake env after fetching the Mathlib cache")
    order.prepare()
    start = monotonic()
    subprocess.run(["lean", "--version"], cwd=ROOT, check=True)
    print(f"Checking {len(deps)} modules for {opts.target} with {opts.jobs} worker(s)", flush=True)
    with TemporaryDirectory(prefix="five-pairs-") as tmp:
        dest = Path(tmp).resolve()
        env = os.environ.copy()
        env["LEAN_NUM_THREADS"] = "1"
        # Every local import is built in this invocation before it is used.
        env["LEAN_PATH"] = str(dest) + os.pathsep + env["LEAN_PATH"]
        with ThreadPoolExecutor(max_workers=opts.jobs) as pool:
            pending, ready, count = {}, [], 0
            while order.is_active():
                ready.extend(sorted(order.get_ready()))
                while ready and len(pending) < opts.jobs:
                    name = ready.pop(0)
                    pending[pool.submit(compile_module, name, dest, env)] = name
                done, _ = wait(pending, return_when=FIRST_COMPLETED)
                for future in done:
                    name = pending.pop(future)
                    result, elapsed = future.result()
                    print(result.stdout, end="")
                    if result.returncode or not (dest / (name + ".olean")).is_file():
                        print(f"FAILED {name} with exit code {result.returncode}", file=sys.stderr)
                        return 1
                    count += 1
                    print(f"[{count}/{len(deps)}] {name} passed in {elapsed:.1f}s", flush=True)
                    order.done(name)
    print(f"Completed {opts.target} in {monotonic() - start:.1f}s")
    return 0


if __name__ == "__main__":
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
