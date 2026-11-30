# Logs

Original logs from the formalization work session (toolchain `leanprover/lean4:v4.33.1`).
Paths inside the logs refer to the original cloud workspace and are kept as historical evidence.

| File | Meaning |
| --- | --- |
| `finite_structure.log` | `#print axioms` output of `A104320_FiniteStructure.lean`: only standard axioms `propext`, `Quot.sound`; `obstruction_143` axiom-free |
| `naive_boundary_rejection.log` | kernel rejection of `attempts/Rejected_NaiveBoundary.lean`: `decide` proved `a 5 = 0` is false |
| `rejection_reduction.log` | kernel rejection of `attempts/Rejected_Reduction.lean`: free-variable `decide` + type mismatch |
| `statement_comparison.log` | normalized statement comparison against the upstream entry (text-level, not a Mathlib comparator) |

Note: the compile log of `A104320_SpecialCases.lean` in the original session was an **empty
file** — exit code 0 with zero warnings and zero errors. That is the success criterion stated
in the README; the empty log itself is not reproduced here.
