# Normalize the existing almost-flat shift theorem / 已有移位定理的精确归一化桥接

Status: **ready** in this registry. The [independent source audit](../../preparation/request-843/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

In every odd d≥3, if v has the specified almost-flat reflection coordinates and ψ=v/√L is a Weyl–Heisenberg SIC fiducial, then for each nonzero j, ⟨ψ,X⁻²ʲψ⟩=ψⱼ²/(√(d+1)|ψⱼ|²).

对每个奇数维 d≥3，若 v 满足指定的几乎平坦反射坐标条件，且 ψ=v/√L 是 Weyl–Heisenberg SIC fiducial，则每个非零 j 都满足 ⟨ψ,X⁻²ʲψ⟩=ψⱼ²/(√(d+1)|ψⱼ|²)。

The normalized quotient is the convention used to compare SIC phases; an unnormalized equation with a different first-coordinate phase can change the displayed sign.

归一化商式是比较 SIC 坐标相位所需的准确约定。若忽略首坐标相位、归一化因子或负偶数移位，显示出来的符号就可能错误。

## Proof contribution and credit / 证明贡献与署名

The pinned workspace contains Mathlib only. Formalize the written autocorrelation and phase-saturation argument, or port the credited upstream theorem and all needed helpers into `proofs/request-843/Modules/`. The supplied [comparison module](../../preparation/request-843/sources/comparison.lean) is a source reference, not an installed import. Identify the character and overlap conventions, prove ψⱼ is nonzero for j≠0, and carry the exact norm factor through the complex quotient. Preserve the negative even shift and the conjugate-linear-first convention.

固定工作区仅依赖 Mathlib。可以形式化原文的自相关与相位饱和论证，也可以保留署名，将已有上游定理及所需辅助引理移植到 `proofs/request-843/Modules/`。所附比较模块是来源参考，并未安装为可直接导入的依赖。随后对应 character 与 overlap 的约定，证明 j≠0 时 ψⱼ 不为零，并把准确的范数因子传入复数除法；保留首变量共轭线性和负偶数移位。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `start_here`. The inspected [upstream unnormalized theorem](https://github.com/the-omega-institute/trureturing/blob/d4a6bd75fd78850fed8cf60aebb6ce7fceffa2e1/D5/S3/Quantum/Magic/BengtssonGrasslAlmostFlatSIC.lean#L310) supplies the mathematical implication. In this Mathlib-only workspace the proof still needs the written argument or a credited local port, followed by the definition, phase, nonzero-coordinate and normalization bridges. This target supplies request #845.

编辑建议：已审计的上游非归一化定理供应数学结论；本工作区仍须形式化书面证明或移植带署名的辅助代码，再把定义、相位、非零坐标及归一化分式准确接上。它供应 #845，已有定理及代码的作者保留原有贡献。

Prerequisites: Complex inner-product scaling and positive normalization; Reuse across definitions, finite overlap sums and complex division.

数学背景：复内积的标量缩放；正范数和非零坐标。Lean 背景：跨模块定义等价；矩阵重叠与有限和桥接；复数除法和正平方根。

Effort: The mathematical conclusion is already known. Formalization includes the finite Fourier/autocorrelation foundations unless the credited helpers are ported locally, as well as the exact normalization bridge. The admitted target has already elaborated; its complete proof remains to be contributed.

工作性质：数学结论已有证明；若不移植已有辅助代码，就需要在固定环境内完成有限 Fourier 与自相关基础，再处理准确的归一化桥接。已准入的命题已经编译，等待贡献的是完整证明。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：选择书面论证或带署名的本地移植路线，明确所需辅助引理，再对应 ansatz、overlap、character 与 normalization 的定义，证明 ψⱼ 非零并完成归一化分式消去。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-843/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-843/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-843/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/843
Target: request-843
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #843](https://github.com/the-omega-institute/trureturing-requests/issues/843).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `ffa73cb018838c1dcbfac135f62bb64d28829780535c67148a713756cd11f5bb`.
- [Current author-side proposal](../../preparation/request-843/proposal.json) and [compatibility change record](../../preparation/request-843/compatibility-revision.json). The [original proposal](../../preparation/request-843/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-843/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-843/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-843/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `04db15178e6790d78a9b4fcd68bbbe429a324e8e4d81384b51611a32a0170c9e`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-843/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
