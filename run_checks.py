"""Run every companion check with the same Python interpreter. Python 3.10+."""
from pathlib import Path
import os
import subprocess
import sys


SCRIPTS = (
    "verify_proof_reuse.py",
    "check_graph_sharing.py",
    "verify_bounds.py",
    "verify_valuation.py",
    "verify_extensions.py",
    "verify_prediction.py",
    "sat_self_reduction.py",
    "verify_inverse_parity.py",
    "verify_ips_degree.py",
    "verify_boolean_separator.py",
    "verify_full_promise.py",
    "verify_extraction.py",
)


def main():
    if sys.version_info < (3, 10):
        raise SystemExit("Use Python 3.10 or later.")
    if not __debug__:
        raise SystemExit("Assertions must be enabled. Use plain python3.")
    root = Path(__file__).resolve().parent
    env = {**os.environ, "PYTHONHASHSEED": "0", "PYTHONUTF8": "1"}
    print("Certified Algorithm Discovery / Version 16", flush=True)
    for name in SCRIPTS:
        print(f"\n--- {name} ---", flush=True)
        subprocess.run([sys.executable, "-B", str(root / "checks" / name)],
                       cwd=root, env=env, check=True)
    print(f"\nPASS. All {len(SCRIPTS)} programs completed with assertions enabled.")


if __name__ == "__main__":
    main()
