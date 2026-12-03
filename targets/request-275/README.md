# Transfer sharp projection extrema to positive contractions / 把投影极值传递到正收缩算符

Status: **ready** in this registry. The [independent source audit](../../preparation/request-275/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every positive finite length and every finite-dimensional density state, replace the projections in the same right-nested Jordan expectation by arbitrary Hermitian positive contractions 0≤Aⱼ≤I. The exact interval remains [−cₙ,1], and both endpoints are attained over such families, states and finite dimensions at every length.

对每个正有限长度与有限维密度矩阵，在同一个右嵌套 Jordan 期望中用任意 Hermitian 正收缩 0≤Aⱼ≤I 代替投影，准确区间仍为 [−cₙ,1]，且对每个长度，在这些族、状态及有限维数中两个端点都可达到。

Intermediate eigenvalues between zero and one do not enlarge the exact interval. This makes the projection result usable for general measurement effects rather than just ideal yes/no projections.

介于零和一之间的中间特征值不会扩大准确区间，从而可将投影结论用于一般测量效应，而不只用于理想的是非投影。

## Proof contribution and credit / 证明贡献与署名

Give the finite spectral-threshold convex decomposition, including the zero projection, and use multilinearity in every observable. Reuse projection endpoint witnesses to prove sharpness instead of merely obtaining a bound.

需要给出有限的谱阈值凸分解并包含零投影，再利用对每个可观测量的多线性。应复用投影端点见证证明尖锐性，而不只给出一个有效界。

Abbott, Silva, Wechs, Brunner and Branciard posed the pointer-product conjecture. The spectral recursion, invariant interval and asymptotic rate are credited in the note to Sun–Luo–Ye, with the Jordan-product estimate attributed to Strang. Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI) give this complete pointer adaptation, finite-length construction and corollaries. Existing fixed-witness Lean credit is preserved.

指针乘积猜想由 Abbott、Silva、Wechs、Brunner 与 Branciard 提出。论文把谱递推、不变区间和渐近速率归于 Sun–Luo–Ye，并把 Jordan 乘积估计归于 Strang。Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）给出完整的指针问题改写、各有限长度的达到构造及推论；已有固定反例 Lean 代码的署名保留。

## Preparation route / 准备路线

Editorial priority: `next`. The interval bounds and attaining projection witnesses from request #274 transfer to positive contractions by spectral-threshold convex decomposition and multilinearity. Its scalar asymptotics are not needed for this transfer.

编辑建议：274的区间界和实际端点见证到位后，谱阈值凸分解与多线性就把全部区间传到一般测量效应。无需把274的标量渐近部分当作此桥接的前提。

Prerequisites: Finite spectral decomposition, threshold projections and convex combinations; Hermitian spectra, PSD order, multilinearity and explicit endpoint witnesses.

数学背景：有限谱分解；阈值投影和凸组合；Jordan期望的多线性。Lean 背景：Hermitian有限谱；PSD序与有限凸组合；多线性展开和端点见证。

Effort: A finite spectral bridge after the required bounds and witnesses; citing a missing supplier cannot complete it.

工作性质：供应界和见证后的有限谱桥接；若缺274的相关部分，不能仅凭一句引用完成。

Recorded source proof inputs or construction reuse: #274. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先将一个0≤A≤I写成有限投影凸组合，包含零投影，再逐个变量用多线性展开并复用投影端点。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-275/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-275/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-275/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/275
Target: request-275
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #275](https://github.com/the-omega-institute/trureturing-requests/issues/275).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `e7afc41d043849c6f5d3565f5bc4c5c54cfe5e1dcb7d30851063de7a48d345fc`.
- [Current author-side proposal](../../preparation/request-275/proposal.json) and [compatibility change record](../../preparation/request-275/compatibility-revision.json). The [original proposal](../../preparation/request-275/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-275/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-275/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-275/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `3a3b77c282fe065958566f74e31ce2ccaa8647954be85f3dac5a11541f00b471`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-275/sources/note.tex): Complete Section 1 definitions and Section 2 Theorem 1/proof; Corollary 2 and spectral-threshold proof. SHA-256 `be88abca77659a879bca77ea54205614f48708a4c754b7811c9a092fa5045c31`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
