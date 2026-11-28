# An Euler-form counterexample to prime-factor inclusion

Euler form means $n=p^a m^2$, with $p$ prime, $p\equiv a\equiv1\pmod4$,
$m>0$ and $\gcd(p,m)=1$. Let $\Omega(n)$ count prime factors with multiplicity
and $\omega(n)$ count distinct prime factors.

Prove that $5$ is of Euler form, that $\Omega(5)\ge4\omega(5)-3$, and that
$\Omega(5)\not\ge3\omega(5)$. All three clauses belong to the fixed
[Lean target](Target.lean). Mathlib provides the prime-factor counts.

[Shared request #735](https://github.com/the-omega-institute/trureturing-requests/issues/735)
registers this explicit counterexample to the universal inclusion clause in
Joshua Zelinsky's *On the Total Number of Prime Factors of an Odd Perfect Number*,
[Integers 21 (2021), A76, section 7, pages 47–48](https://math.colgate.edu/~integers/v76/v76.pdf#page=47).
The source domain is Euler-form integers; it does not assume that the witness is
an odd perfect number. The finite witness does not settle the separate density clause.

An [accepted proof](../../proofs/request-735/Solution.lean) is available for
reading and shared-library integration. This target is no longer open for a
second proof submission; follow the shared request for its integration status.
The platform's own proof work retains attribution without leaderboard points.
