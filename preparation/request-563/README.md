# Coprime-exponent coefficient congruence — preparation

This directory preserves the source preparation for the existing canonical [request #563](https://github.com/the-omega-institute/trureturing-requests/issues/563). Its independent correspondence audit is supplied in `audit.json`. The protected `targets.json` on main and its successful pinned Lean elaboration gate determine readiness; preparation evidence alone never opens proof submissions.

For natural numbers (N\ge1), (m>0) with (gcd(m,N!)=1), and every integer formal power series (B) with constant coefficient one, the candidate requires

\[
(m:\mathbb Z)\mid [x^j]B^m\quad\text{for every }1\le j\le N.
\]

The source is version 2, Section 2, Lemma 1 of Haobo Ma and Wenlin Zhang's *Prime-index divisibility in Hanna's OEIS A381355*. The complete immutable manuscript is attached as `sources/hanna-note.tex`; its URL, version locator and actual SHA-256 are in `proposal.json`. Paul D. Hanna's sequence questions, the written proof and existing formal contributions keep their distinct credit.

The useful mechanism is exact division in the subsequent coefficient recursion. For each (1\le k\le N), coprimality with (N!) gives (gcd(k,m)=1). Using (k\binom{m}{k}=m\binom{m-1}{k-1}) gives (m\mid\binom{m}{k}). Write (B=1+U), with zero constant coefficient for (U), and expand the finite binomial sum. Terms (k>j) have zero coefficient in degree (j); every other nonconstant term has its coefficient divisible by (m). This includes (k>m), whose binomial coefficient is zero. No analytic convergence enters.

A separate reviewer must check every quantifier, the integer/natural coercion, constant-coefficient characterization of (1+x\mathbb Z[[x]]), every degree in the closed range, and the equivalence with the source's ideal congruence. Test nonvacuity with (m=1) for arbitrary (N), and with the composite example (m=25,N=4,B=1+x): the four coefficients are 25, 300, 2300 and 12650, all divisible by 25. Degree 5 has coefficient 53130, which is not divisible by 25; higher degrees must not be added. Dropping coprimality fails at (m=2,N=2,B=1+x,j=2), with coefficient 1. Degree zero must not be added: its coefficient is one. These elementary arithmetic checks support preparation and are not Lean verification.

`Target.lean` and the inline target in `proposal.json` must match exactly. The existing public profile is Lean 4.35.0 with Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; dependency-file hashes are frozen in the proposal. The prime-only source named by the issue does not cover this full quantifier. The preparer and separate reviewer read the complete 14,366-byte module at both published revisions; the bytes agree, with SHA-256 `661e2b32eef772f61f40850c35caa5c01e140f384adb20b83749c2a76032f59c`. Its private `low_prime_coeff` explicitly assumes `Nat.Prime p` and `j < p`. This scoped comparison does not certify global coverage. The remaining steps are actual pinned Linux elaboration (including the closed-Prop guard) and protected owner maintenance review. Existing admitted targets and accepted proofs are unchanged.

The separate implementation flight `sshx-6b0c16382001ab90fcabae3e-attempt-1`
read the complete immutable source and live canonical request and recorded its
independent clause-level correspondence/nonvacuity judgment in `audit.json`.
The original proposal, source and target are unchanged. This audit supports
Lemma 1, including m=1 and composite exponents; it grants no admission or proof
credit. Admission uses real pinned Lean elaboration and protected maintainer acceptance.
The exact target is recorded at `targets/request-563/Target.lean`; a preparation
review is not a proof or credit receipt.
