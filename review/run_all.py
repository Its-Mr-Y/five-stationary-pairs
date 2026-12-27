"""Reproduce the five-pair review and compare all archived outputs."""
from difflib import unified_diff
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory


REVIEW = Path(__file__).resolve().parent
ORIGINAL = REVIEW.parent / "orbit-checks"
PYTHON = [sys.executable, "-B"]
PWSH = ["pwsh", "-NoProfile", "-NonInteractive", "-File"]


def compare(label, expected, actual):
    # Text-mode reads and subprocesses normalize CRLF and LF.
    if expected != actual:
        diff = unified_diff(expected.splitlines(True), actual.splitlines(True),
                            fromfile=label, tofile="new run")
        raise SystemExit(f"Mismatch in {label}\n" + "".join(diff))
    print(f"Matched {label}", flush=True)


def run(command, log=None, cwd=REVIEW):
    print("Running", *command[1:], flush=True)
    result = subprocess.run(command, cwd=cwd, stdout=subprocess.PIPE,
                            text=True, encoding="utf-8")
    if result.returncode:
        print(result.stdout, file=sys.stderr)
        raise SystemExit(f"{command[-1]} failed with exit code {result.returncode}")
    if log:
        compare(log, (REVIEW / log).read_text(encoding="utf-8"), result.stdout)


def main():
    if not __debug__:
        raise SystemExit("Enable Python assertions and run without -O.")
    if not shutil.which("pwsh"):
        raise SystemExit("PowerShell 7 with .NET Int128 support is required.")
    run(PYTHON + ["independent.py"], "coefficients.log")
    run(PYTHON + ["collar_independent.py"], "appendix.log")
    run(PWSH + ["verify-ordinary.ps1"], "integer.log")
    run(PWSH + ["verify-cusp.ps1"], "cusp.log")
    run(PWSH + ["negative-controls.ps1"], "negative.log")
    run(PYTHON + ["stress.py", "2"], "stress.log")
    run(PYTHON + ["nearcritical.py"], "nearcritical.log")
    run(PYTHON + ["../checks/check_collar.py"], "collar.log")

    # Keep generated files separate from both the published inputs and the logs.
    with TemporaryDirectory() as tmp:
        work = Path(tmp).resolve()
        plan = work / "plan.txt"
        run(PWSH + ["trace.ps1", "-OutputPath", str(plan)], "trace.log")
        compare("plan.txt", (REVIEW / plan.name).read_text(encoding="ascii"),
                plan.read_text(encoding="ascii"))
        for source in ("generate.py", "cusp.py", "sym.py", "Cert.cs", "Cusp.cs", "run.ps1"):
            shutil.copyfile(ORIGINAL / source, work / source)
        run(PYTHON + ["generate.py"], "generate.log", cwd=work)
        run(PYTHON + ["cusp.py"], cwd=work)
        if (ORIGINAL / "data.bin").read_bytes() != (work / "data.bin").read_bytes():
            raise SystemExit("Mismatch in data.bin")
        print("Matched data.bin", flush=True)
        compare("cusp.txt", (ORIGINAL / "cusp.txt").read_text(encoding="ascii"),
                (work / "cusp.txt").read_text(encoding="ascii"))
        run(PWSH + ["run.ps1"], "rerun.log", cwd=work)
    print("All 11 review logs, the subdivision plan and both coefficient tables matched.")


if __name__ == "__main__":
    main()
