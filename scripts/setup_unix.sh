#!/usr/bin/env bash
# Install elan + Lean 4.33.1 (pinned), then verify all passing proof files.
set -euo pipefail
curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain leanprover/lean4:v4.33.1
source "$HOME/.elan/env"
lean --version
root="$(cd "$(dirname "$0")/.." && pwd)"
for f in A104320_FiniteStructure.lean A104320_SpecialCases.lean Warmup_SumOdds.lean; do
  echo "== verifying $f =="
  lean "$root/$f"
done
echo "ALL_VERIFIED"
