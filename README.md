# A104320 Lean Proofs — Finite Results Toward Sloane's Ternary-Zero Conjecture

Machine-checked Lean 4 proofs of **finite instances** and **structural lemmas** related to
OEIS [A104320](https://oeis.org/A104320) (number of zeros in the ternary representation of `2^n`),
together with an **honest record of failed attempts**, including kernel rejection logs.

> **Status: the main conjecture remains OPEN.**
> This repository does **not** contain a proof of Sloane's conjecture
> `∀ n > 15, a(n) > 0`. It contains only kernel-verified finite cases and auxiliary lemmas,
> plus documented dead ends. No `sorry`, no `native_decide`, no custom axioms anywhere.

- [中文说明](README_zh.md)
- Toolchain pinned: `leanprover/lean4:v4.33.1` (matches upstream `lean-toolchain`)
- License: Apache-2.0
- CI: GitHub Actions re-checks every proof on each push (`.github/workflows/verify.yml`)

## The conjecture

From [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures),
pinned at commit `d0fda0934a9d758a213534fe0c14936c4386f777`,
file `FormalConjectures/OEIS/104320.lean` (verbatim excerpt; full file in `reference/`):

```lean
def a (n : ℕ) : ℕ :=
  (Nat.digits 3 (2 ^ n)).count 0

/--
Conjecture from N. J. A. Sloane: $a(n) > 0$ for $n > 15$.
-/
@[category research open, AMS 11]
theorem conjecture : ∀ n : ℕ, 15 < n → a n > 0 := by
  sorry
```

## What is actually proved here

All proofs use **only the Lean 4 core library** (no Mathlib). Since core Lean has no
`Nat.digits`, the ternary expansion is reimplemented as `digits3` with the same defining
equations (`digits 0 = []`; `digits n = n % 3 :: digits (n / 3)` for `n ≠ 0`), using
fuel-bounded structural recursion so that `decide` works in the kernel. Pointwise
equivalence with Mathlib's `Nat.digits 3` is argued at the level of defining equations,
**not machine-checked** — see "Caveats" below.

### `A104320_SpecialCases.lean` (kernel-verified, zero warnings)

| Kind | Declarations | Content |
| --- | --- | --- |
| finite cases | `z0 z1 z2 z3 z4 z15` | zero instances: `a n = 0` for `n ∈ {0,1,2,3,4,15}` |
| boundary scan | `p5` | `a 5 > 0` — refutes the naive reading "no zeros before 16" |
| finite cases | `c16` … `c24` | `15 < n → a n > 0` for `n = 16..24`, same shape as the conjecture |
| lemma | `two_pow_mod_three` | `2^n % 3 ∈ {1,2}` |
| lemma | `three_not_dvd_two_pow` | `¬ 3 ∣ 2^n` (last ternary digit nonzero; does **not** imply the conjecture) |

### `A104320_FiniteStructure.lean` (kernel-verified, zero warnings)

| Kind | Declarations | Content |
| --- | --- | --- |
| structure | `adm`, `adm_succ` | admissible suffixes (all low ternary digits nonzero) and their decomposition |
| lifting law | `lift_law_d1` | depth 1→2: each admissible 1-suffix has exactly 2 admissible lifts (`t = 1,2`); `t = 0` rejected — the minimal heart of Saye's recursive tree |
| obstruction | `obstruction_143` | `n = 143 > 15` yet the low 20-digit window of `2^143` has no zero: a concrete barrier to any fixed-depth proof route |
| lemmas | `two_pow_mod_three`, `three_not_dvd_two_pow` | as above |
| finite cases | `c32 c48 c64` | spot checks |

Axiom audit (`#print axioms`, see `logs/finite_structure.log`):

```
'lift_law_d1' depends on axioms: [propext, Quot.sound]
'obstruction_143' does not depend on any axioms
'three_not_dvd_two_pow' depends on axioms: [propext, Quot.sound]
```

`propext` and `Quot.sound` are standard Lean axioms. No `sorryAx`, no `Lean.ofReduceBool`.

### `Warmup_SumOdds.lean`

Environment smoke test: sum of the first `n` positive odd numbers equals `n²`.

## Failed attempts (kept on purpose)

`attempts/` contains the red-team attempts **that the kernel rejected**, with original logs:

| File | Why it fails |
| --- | --- |
| `Rejected_NaiveBoundary.lean` | claims `a 5 = 0`; kernel `decide` proved it **false** (real counterexample to the naive boundary reading) |
| `Rejected_Reduction.lean` | route R1 (fixed-depth low window): `decide` cannot close over a free variable `n`, and window ≠ full expansion (missing prefix lemma); the route itself is ruled out by the literature (Repunit 2026: admissible suffixes survive at every depth) |

These files **do not compile by design** and are excluded from CI.

## Background and known results

| Result | Source |
| --- | --- |
| Both ternary conjectures (no-0 and no-2) verified up to `n ≤ 2·3^45 ≈ 5.9×10^21`; periodicity `T_d = 2·3^{d-1}`; lifting law | R. I. Saye, *On two conjectures concerning the ternary digits of powers of two*, 2022, [arXiv:2202.13256](https://arxiv.org/abs/2202.13256) |
| Admissible residue classes have density `(2/3)^d` at depth `d`; the admissible suffix tree never terminates ⇒ no fixed finite depth suffices | *Repunit Coordinates for the Erdős Ternary-Digit Problem*, 2026, [arXiv:2610.03789](https://arxiv.org/abs/2610.03789) |
| 3-adic / Cantor-set intersection framework for ternary digit problems | J. C. Lagarias, *Ternary expansions of powers of 2*, J. London Math. Soc. 79 (2009) 562–588, [arXiv:math/0512006](https://arxiv.org/abs/math/0512006) |
| Digit frequencies near-uniform for `n ≤ 10^6` (statistical, not a proof) | C. Roettger, *Ternary Digits of Powers of Two*, 2025, [arXiv:2511.03861](https://arxiv.org/abs/2511.03861) |
| Exceptional set conjectured to be `{0,1,2,3,4,15}` | OEIS [A102483](https://oeis.org/A102483) |

Additional references cited in the handover report (not independently re-verified for this
package): Abram & Lagarias 2014; Dimitrov & Howe 2021/2025; Dupuy & Weirich 2016.

An independent Python scan in the original work session covered `n = 16..100000` and found
**0 counterexamples** (42 low-window survivors re-checked by full expansion). The scan script
was not preserved in the handover package; the result is reported as recorded in
`docs/deadend_report_zh.md`.

## Reproduce

One-command setup (installs elan + Lean 4.33.1, then compiles the main proof file):

```bash
# macOS / Linux
bash scripts/setup_unix.sh

# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File scripts/setup_windows.ps1
```

Manual check of any passing file (from the repository root):

```bash
lean A104320_FiniteStructure.lean    # exit code 0, no warnings
lean A104320_SpecialCases.lean
lean Warmup_SumOdds.lean
```

Success criterion: exit code 0, no warnings, and `#print axioms` output contains neither
`sorryAx` nor `Lean.ofReduceBool`.

Tips: do not place the repo in a cloud-sync folder or a filesystem without symlink support;
if GitHub downloads are slow, use a proxy or mirror, but keep the toolchain pinned at v4.33.1.

## Caveats (human review points)

1. `digits3` ↔ Mathlib `Nat.digits 3` equivalence is argued via defining equations, not
   machine-checked (Mathlib was not built in the original session).
2. The finite cases cover `n = 16..24` plus spot checks `32, 48, 64`; extending the range only
   requires adding `decide` lemmas.
3. `3 ∤ 2^n` guarantees only that the **last** ternary digit is nonzero; it says nothing about
   middle digits and is not a proof route to the conjecture.

## Repository layout

```
A104320_FiniteStructure.lean   verified: lifting law, obstruction, mod-3 lemmas, spot checks
A104320_SpecialCases.lean      verified: finite cases n=16..24, zero instances, boundary scan
Warmup_SumOdds.lean            verified: warm-up theorem
attempts/                      kernel-rejected attempts (do NOT compile by design)
logs/                          original compile / rejection / statement-comparison logs
reference/                     verbatim upstream entry + pinned commit info
docs/                          handover reports (Chinese, AI-generated)
scripts/                       one-command setup + verification scripts
.github/workflows/verify.yml   CI: re-check all passing files on push
```

## Attribution and license

- Conjecture statement and sequence definition quoted from
  [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
  (Apache-2.0), commit `d0fda0934a9d758a213534fe0c14936c4386f777`. The quoted entry file is
  reproduced verbatim in `reference/` with its original copyright header.
- The proof files, logs and reports in this repository were **generated by AI** during a
  formalization work session, and are released under Apache-2.0 (see `LICENSE` and `NOTICE`).
- This project is not affiliated with Google DeepMind or the Formal Conjectures authors.
