# Low coefficients of a power with a coprime exponent / 互素指数幂的低次系数

Status: **ready** on the protected `main` registry. The [independent source audit](../../preparation/request-563/audit.json) supports the exact [Target.lean](Target.lean). [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated these target bytes; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved. The contribution now needed is a complete proof.

状态：受保护的 `main` 注册表中为**可参与证明**。独立来源审计支持这一精确命题，保留的固定环境 CI 已实际编译这些命题字节；现在等待完整证明。

## Mathematics and value / 数学与价值

Let N≥1 and m>0 be natural numbers with gcd(m,N!)=1. For every integer formal power series B with constant coefficient one, prove that m divides the coefficient of Xʲ in Bᵐ for every 1≤j≤N. The constant coefficient and degrees above N are outside this divisibility assertion. The target includes m=1 and composite exponents.

设自然数 N≥1、m>0，且 gcd(m,N!)=1。对任意常数项为 1 的整系数形式幂级数 B，证明每个 1≤j≤N 都满足 m 整除 Bᵐ 的 Xʲ 系数。结论不包含常数项或 N 以上的次数；指数可以是 1，也可以是合数。

This lemma makes the divisions in Hanna's generating-series coefficient construction exact. Its factorial-coprime generality supplies the exponent schedules and logarithmic divisibility in [request #565](../request-565/README.md) and [request #570](../request-570/README.md). A proof only for prime exponents misses this useful generality.

这个引理保证 Hanna 生成函数逐项构造时的除法能够得到整数，并为 #565、#570 的互素指数安排与对数整除性提供基础。只证明素数指数情形无法覆盖这套通用构造。

## Proof contribution and credit / 证明贡献与署名

Write B=1+U, where U has zero constant coefficient, and expand the finite binomial sum. Terms Uᵏ with k>j contribute no coefficient in degree j. For 1≤k≤j≤N, coprimality with N! gives gcd(k,m)=1; combine this with k·choose(m,k)=m·choose(m−1,k−1) to prove m divides choose(m,k). Terms k>m have zero binomial coefficient, and the k=0 term contributes only at degree zero. Carry these facts through formal power-series coefficients without a convergence assumption.

令 B=1+U，U 的常数项为零，展开有限二项式和。k>j 时 Uᵏ 的 j 次系数为零；1≤k≤j≤N 时，由与 N! 互素推出 gcd(k,m)=1，再用二项式恒等式得到 m 整除 choose(m,k)。k>m 的二项式系数为零，k=0 只影响常数项。需要把这些事实完整接到形式幂级数系数上，不需要解析收敛假设。

Preserve the endpoint j=N and the m=1 case. For B=1+X, m=25 and N=4, the four relevant coefficients are 25, 300, 2300 and 12650. Degree five has coefficient 53130 and is intentionally excluded. Without coprimality the claim fails at m=N=j=2, where the coefficient is one.

必须保留 j=N 与 m=1。B=1+X、m=25、N=4 时四个低次系数为 25、300、2300、12650；五次系数为 53130，本来就不在结论范围。去掉互素假设会在 m=N=j=2 时失败，此时系数为 1。

This is Lemma 1 of version 2 of Haobo Ma (Chrono AI) and Wenlin Zhang's (NUS and Chrono AI) *Prime-index divisibility in Hanna's OEIS A381355*. Paul D. Hanna retains credit for the sequence questions. Preserve existing Mathlib and upstream Lean authorship. The compared upstream private `low_prime_coeff` assumes a prime exponent and j<p; the fixed target requires all positive factorial-coprime exponents.

这是 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）论文第二版的引理 1。数列问题保留 Paul D. Hanna 的贡献，已有 Mathlib 与上游 Lean 作者保留原有署名。比较过的上游私有引理 `low_prime_coeff` 要求指数为素数且 j<p；本任务要求全部与阶乘互素的正整数指数。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-563/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-563/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-563/Modules/**/*.lean`; keep the target and environment fixed.
3. Open one proof-only PR to **`the-omega-institute/mathesis-contribute:main`**
   with the two-line body below. Local Lean is optional. Read the **Mathesis
   contribution** CI result and push corrections to the same PR.

```lean
import Target

theorem wishpool_solution : wishpool_target_prop := by
  -- Write the complete proof here.
```

Copy this PR body:

```text
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/563
Target: request-563
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #563](https://github.com/the-omega-institute/trureturing-requests/issues/563).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `669eec3f275db0c5fcff5dd1107741693a47cf2a30ed2ed8c32ab70cd910f2a3`.
- [Source proposal](../../preparation/request-563/proposal.json) and [independent source audit](../../preparation/request-563/audit.json). Their historical preparation-stage comments retain their original meaning; current readiness is recorded in [targets.json](../../targets.json) on `main` and the admitted elaboration evidence above.
- [Complete local source](../../preparation/request-563/sources/hanna-note.tex) and [pinned published source, Section 2, Lemma 1](https://github.com/mathesis-papers/hanna-a381355/blob/2a3346045b10b69a52bb55af331d6c54b3f68ec0/versions/v2/manuscript/note.tex#L64), SHA-256 `af660481b6cb99024d7a9489053464bde2e1b2ad22324642ec495de9eabda061`.
- [Shared request #563](https://github.com/the-omega-institute/trureturing-requests/issues/563), canonical title/body SHA-256 `bcdbce5a579b1d02b652d024985509dd8256b605e059085e2a8f91803c411045`.
