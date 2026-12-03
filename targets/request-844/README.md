# Clock overlaps from almost-flat magnitudes / 由幅度直接得到时钟重叠

Status: **ready** in this registry. The [independent source audit](../../preparation/request-844/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every cyclic dimension d≥2 and every vector satisfying the almost-flat ansatz, ψ=v/√L has ⟨ψ,Zᵇψ⟩=1/√(d+1) for all nonzero b, with no SIC assumption and no parity restriction.

对每个循环维数 d≥2 以及满足几乎平坦条件的向量，ψ=v/√L 在所有非零 b 上满足 ⟨ψ,Zᵇψ⟩=1/√(d+1)。这里不需要 SIC 假设，也不要求维数为奇数。

This separates the clock equations determined purely by coordinate magnitudes from the shift phase equations that need the stronger SIC structure.

这一区分说明时钟算子的重叠由坐标绝对值就能确定，而移位算子的相位方程需要更强的 SIC 结构。

## Proof contribution and credit / 证明贡献与署名

Sum the nontrivial cyclic character over the flat coordinates and retain the distinguished zero coordinate. Prove the exact normalization yields a positive real overlap, beyond a modulus-only assertion.

需要对非平凡循环特征求和，并准确保留零坐标的特殊幅值；经过归一化证明重叠本身是正实数，而不仅是其模长。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `start_here`. A focused entry to this source's phase conventions: finite character orthogonality computes the exact clock overlap without a SIC premise. Preserve Bengtsson–Grassl's attribution for the known formula.

编辑建议：只需范数和有限循环特征正交性，且不需要SIC假设；适合作为这一组相位约定的首个可审查桥接。原文及审计保留BG已有公式的署名。

Prerequisites: Finite cyclic characters and complex-vector normalization; ZMod character sums, conjugation, normSq and real/complex coercions.

数学背景：有限循环群特征正交性；复向量范数与归一化。Lean 背景：ZMod与stdAddChar；有限复数和、conj与normSq；正实数/复数标量转换。

Effort: One finite Fourier calculation; exact phase conventions and the positive real value require more than an overlap-modulus calculation.

工作性质：单个有限Fourier计算；定义约定和精确正实数值比模长结论更重要。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先统一显式相位与ZMod.stdAddChar，再把非零特征和化为零，单独保留第0坐标并约去正归一化因子。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-844/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-844/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-844/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/844
Target: request-844
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #844](https://github.com/the-omega-institute/trureturing-requests/issues/844).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `e0063db72a1055e9df61de4e7fb49ee700a7915b220f75db5c0f81369f3e5efc`.
- [Current author-side proposal](../../preparation/request-844/proposal.json) and [compatibility change record](../../preparation/request-844/compatibility-revision.json). The [original proposal](../../preparation/request-844/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-844/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-844/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-844/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `9e61bdda16980765319ac39c2b26ba551b6171349388fe314307af2ff66a5161`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-844/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
