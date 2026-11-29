# A proper factor of a Pell-prime candidate

Let $r_0=1$, $r_1=2$, and $r_{n+2}=4r_{n+1}-r_n$. Prove that
$1310719$ divides $r_{65536}$, is greater than one and strictly smaller than
$r_{65536}$, and therefore $r_{65536}$ is composite.

The complete fixed Lean statement is in [Target.lean](Target.lean). All four
clauses are required; a modular calculation must be connected to this original
recurrence. The natural subtraction agrees with the positive increasing integer
sequence. The task is to formalize the written result, not to discover a new
counterexample or decide whether infinitely many sequence terms are prime.

Read [Corollary 5 and the certificate](https://github.com/mathesis-papers/a320043-square-values-refutation/blob/21752c11f028c2b5e224b10ee9406c9286b48fe9/books/a320043-square-values-refutation/en/statements.md#candidate-factor)
and coordinate in [shared request #97](https://github.com/the-omega-institute/trureturing-requests/issues/97).
The note is by Haobo Ma and Wenlin Zhang, DOI
[10.5281/zenodo.24058057](https://doi.org/10.5281/zenodo.24058057).
Preserve Greathouse's 2016 stronger exclusion and Andrews's 2019 explicit factor attribution.

Start with [request #97 in Mathesis](https://mathesis-omega-research.apps.chrono-ai.fun/formalizations?view=list&request=97)
and choose its GitHub starter. You only need a GitHub account; CI can check your
proof without a local Lean installation.

For an optional local workspace, fork and clone this repository, install the
pinned native checker using the [root setup instructions](../../README.md),
then run from the repository root:

```sh
sh tools/prepare-proof.sh request-97
```

Follow the printed commands to open the pinned Lean workspace. Write your proof
in `proofs/request-97/Solution.lean` and any helpers in its `Modules/` directory.
Open one proof PR with the shared request link, following the [contribution guide](../../README.md).
The unchanged statement, Lean kernel and NanoDa are checked independently.
