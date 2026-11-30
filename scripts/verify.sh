#!/usr/bin/env bash
# Verify all passing proof files with an already-installed Lean 4.33.1.
# Fails on any nonzero exit code or any warning/error output.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
lean --version
for f in A104320_FiniteStructure.lean A104320_SpecialCases.lean Warmup_SumOdds.lean; do
  echo "== verifying $f =="
  out="$(lean "$root/$f" 2>&1)"
  if [ -n "$out" ]; then
    printf '%s\n' "$out"
    case "$f" in
      A104320_FiniteStructure.lean)
        # Expected: only the three #print axioms info lines, no warnings/errors.
        if printf '%s\n' "$out" | grep -Ei 'warning|error|sorryAx|ofReduceBool'; then
          echo "UNEXPECTED OUTPUT in $f"; exit 1
        fi
        ;;
      *)
        echo "UNEXPECTED OUTPUT in $f (expected silent pass)"; exit 1
        ;;
    esac
  fi
done
echo "ALL_VERIFIED"
