# Normalize the existing almost-flat shift theorem / 已有移位定理的精确归一化桥接

Status: **ready** in this registry. The [independent source audit](../../preparation/request-843/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

In every odd d≥3, if v has the specified almost-flat reflection coordinates and ψ=v/√L is a Weyl–Heisenberg SIC fiducial, then for each nonzero j, ⟨ψ,X⁻²ʲψ⟩=ψⱼ²/(√(d+1)|ψⱼ|²).

对每个奇数维 d≥3，若 v 满足指定的几乎平坦反射坐标条件，且 ψ=v/√L 是 Weyl–Heisenberg SIC fiducial，则每个非零 j 都满足 ⟨ψ,X⁻²ʲψ⟩=ψⱼ²/(√(d+1)|ψⱼ|²)。

The normalized quotient is the convention used to compare SIC phases; an unnormalized equation with a different first-coordinate phase can change the displayed sign.

归一化商式是比较 SIC 坐标相位所需的准确约定。若忽略首坐标相位、归一化因子或负偶数移位，显示出来的符号就可能错误。

## Proof contribution and credit / 证明贡献与署名

Reuse the inspected unnormalized theorem, prove ψⱼ is nonzero for j≠0, and carry the exact norm factor through the complex quotient. Preserve the negative even shift and the conjugate-linear-first convention.

复用已检查的非归一化定理，证明非零坐标 ψⱼ 不为零，并把准确的范数因子传入复数除法；保留首变量共轭线性和负偶数移位。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `start_here`. The inspected existing unnormalized shift theorem supplies the main result. This target adds the exact definition, phase, nonzero-coordinate and normalization bridges, and supplies request #845.

编辑建议：已审计的既有非归一化result供应主要数学结论；当前任务是把定义、相位、非零坐标及归一化分式准确接上，不应重复宣称证明新的SIC猜想。它供应845。

Prerequisites: Complex inner-product scaling and positive normalization; Reuse across definitions, finite overlap sums and complex division.

数学背景：复内积的标量缩放；正范数和非零坐标。Lean 背景：跨模块定义等价；矩阵重叠与有限和桥接；复数除法和正平方根。

Effort: A focused bridge to an existing theorem; its exact closed target still requires a proof, pinned elaboration and admission.

工作性质：定义与归一化桥接；主要供应定理已存在，但当前闭合命题仍需真正形式化、编译和准入。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先证明草稿ansatz/overlap/normalization与既有定义等价，复用result，再证明ψ_j非零并完成归一化分式消去。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Read the [exact fixed statement](Target.lean), its definitions and all quantified cases above. Follow the [contribution instructions](../../CONTRIBUTING.md) using GitHub's web editor or a fork:

1. Coordinate and claim the [existing shared request #843](https://github.com/the-omega-institute/trureturing-requests/issues/843) with `/claim`; use `/unclaim` if you stop.
2. Fork this repository and add `proofs/request-843/Solution.lean` with `import Target` and `theorem wishpool_solution : wishpool_target_prop := by ...`. Optional helper modules go under `proofs/request-843/Modules/`. Prove the complete fixed proposition.
3. Open a PR against `mathesis-papers/contribute:main` changing only that solution and its helpers. CI checks the proof in the pinned environment; local Lean is optional. Read the actual check output and push corrections to the same PR.

先阅读[精确固定命题](Target.lean)、上述定义及所有量词情形，再按[贡献步骤](../../CONTRIBUTING.md)使用 GitHub 网页编辑器或 fork：

1. 在[已有共享请求 #843](https://github.com/the-omega-institute/trureturing-requests/issues/843)协调并用 `/claim`认领；停止时用 `/unclaim`释放。
2. Fork 本仓库，在 `proofs/request-843/Solution.lean` 中导入 `Target`，给出完整 `wishpool_solution : wishpool_target_prop` 证明；辅助模块仅放在 `proofs/request-843/Modules/`。
3. 向 `mathesis-papers/contribute:main` 提交只修改该证明及辅助模块的 PR。无需本地安装 Lean，可由 CI 在固定环境检查；根据实际日志修正并推送到同一 PR。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `ffa73cb018838c1dcbfac135f62bb64d28829780535c67148a713756cd11f5bb`.
- [Current author-side proposal](../../preparation/request-843/proposal.json) and [compatibility change record](../../preparation/request-843/compatibility-revision.json). The [original proposal](../../preparation/request-843/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-843/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-843/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-843/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `04db15178e6790d78a9b4fcd68bbbe429a324e8e4d81384b51611a32a0170c9e`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-843/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
