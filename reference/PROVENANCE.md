# Provenance

- Upstream repository: https://github.com/google-deepmind/formal-conjectures
- Pinned commit: `d0fda0934a9d758a213534fe0c14936c4386f777`
- Entry file: `FormalConjectures/OEIS/104320.lean` (namespace `OeisA104320`)
- Category tag (upstream): `@[category research open, AMS 11]`
- Upstream toolchain (`lean-toolchain`): `leanprover/lean4:v4.33.1`
- Upstream license: Apache-2.0

`upstream_104320.lean` in this directory is a verbatim copy of the entry file at the pinned
commit, including its original copyright header. It is provided for reference only: it imports
`FormalConjecturesUtil` and therefore does not compile standalone (it belongs to the upstream
Mathlib-based project). The standalone proofs at the repository root reimplement the sequence
with core-library-only `digits3`.

The original handover package also contained a full source snapshot of the upstream repository
at the same commit; it is not redistributed here to keep this repository focused. Clone the
upstream repository at the pinned commit if you need the full context.
