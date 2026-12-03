# Mean-square stability from intensity errors / 强度误差到均方相位误差的稳定性

Status: **ready** in this registry. The [independent source audit](../../preparation/request-849/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For odd d≥3 under the same almost-flat reflection ansatz, if every nonzero-shift Weyl intensity error satisfies |Eₐ(b)|≤ε, then (d−1)⁻¹Σₖ≠₀|Aₖ−Cvₖ²|²≤(1+2C)ε, without a SIC assumption.

对奇数 d≥3，在同样的几乎平坦反射条件下，若所有非零移位的 Weyl 模方误差满足 |Eₐ(b)|≤ε，则 (d−1)⁻¹Σₖ≠₀|Aₖ−Cvₖ²|²≤(1+2C)ε；不假设 SIC。

Approximate overlap intensities give an explicit bound on the average phase-equation defect. This yields a quantitative validation tool for candidate vectors that are not exact SICs.

近似的重叠模方条件可以明确控制相位方程的平均误差，因此能用于检验并非精确 SIC 的候选向量。

## Proof contribution and credit / 证明贡献与署名

Use the exact error identity, bound |P| and |Q| each by (d−1)ε using |cos|≤1, and divide by the strictly positive d−1. Keep the stated dimension factor and ε=0 endpoint.

从准确的误差恒等式出发，利用 |cos|≤1 分别证明 |P|、|Q|≤(d−1)ε，再除以严格为正的 d−1。保留原有维数因子和 ε=0 边界。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. Once request #848's exact identity is available, two finite-sum absolute-value bounds and normalization give mean-square stability. This isolates a useful quantitative follow-on from the full Fourier argument.

编辑建议：848的精确恒等式完成后，剩余核心是两个有限和的绝对值界、cos≤1和除以d−1；适合安排为同一来源中较集中的后续贡献。

Prerequisites: Finite-sum triangle inequalities, cosine bounds and positive denominators; Lean absolute sums, real inequalities and division by a positive number.

数学背景：有限和三角不等式；余弦绝对值界；正分母与误差界。Lean 背景：Finset.sum_le_sum/abs_sum；实数不等式和非空索引；正数除法保持不等式。

Effort: A finite estimate with an exact-identity prerequisite; retain the factor 1+2C and the zero-error boundary.

工作性质：依赖精确供应恒等式的有限估计；必须保留1+2C和ε=0，不重新承担整个Fourier恒等式。

Recorded source proof inputs or construction reuse: #848. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：复用848的恒等式，分别证明|P|、|Q|≤(d−1)ε，再说明ε≥0及d−1>0并作精确归一化。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-849/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-849/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-849/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/849
Target: request-849
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #849](https://github.com/the-omega-institute/trureturing-requests/issues/849).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `b9d92303317f8e68c8318b5fc3b87fb077242b94a53ccc8a3130b2ca0564702c`.
- [Current author-side proposal](../../preparation/request-849/proposal.json) and [compatibility change record](../../preparation/request-849/compatibility-revision.json). The [original proposal](../../preparation/request-849/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-849/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-849/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-849/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `c224fe8e784dedb40ae985d8011f992bad0e6f362d96ce2c0412294837578357`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-849/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
