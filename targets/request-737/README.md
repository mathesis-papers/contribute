# The finite exclusions 15 and 30

Neither 15 nor 30 admits a set of distinct positive divisors that is invariant
under `d ↦ n / d` and sums to `2n`. Both exclusions must be proved; there is no
requirement that the set contain 1 or n.

- [Mathesis entry](https://mathesis-omega-research.apps.chrono-ai.fun/formalizations?view=list&request=737)
- [Shared request #737](https://github.com/the-omega-institute/trureturing-requests/issues/737)
- [Exact Lean statement](Target.lean)
- [Contribution instructions](../../README.md)

The strongly pseudoperfect definition and Question 38 come from Tim McCormack
and Joshua Zelinsky, *Weighted Versions of the Arithmetic-Mean-Geometric Mean
Inequality and Zaremba’s Function*, arXiv:2312.11661v4, pp. 17–18. The finite
exclusions are the exact conclusion registered in the shared request; do not
attribute them to a theorem in that source. The target uses Mathlib’s ordinary
positive-divisor finset and finite sets.

This is a small, real formalization task suitable for a first contribution.
The source review checks mathematical correspondence; passing Lean checks is
still required for any submitted proof. Platform validation work is unranked.
