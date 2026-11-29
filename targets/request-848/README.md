# An exact error identity and iff conditions without assuming SIC / 不假设SIC的误差恒等式与充要条件

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For odd d≥3 and the almost-flat reflection ansatz, define the exact squared Weyl intensity errors E, aggregate excess P and cosine coefficient Q. Then Σₖ≠₀|Aₖ−Cvₖ²|²=P+2CQ, and P≤0 together with Q≤0 is equivalent to Aₖ=Cvₖ² for all nonzero k. No SIC premise is used.

设 d≥3 为奇数，v 满足几乎平坦反射条件。定义 Weyl 模方误差 E、总移位超额 P 与余弦系数 Q，则 Σₖ≠₀|Aₖ−Cvₖ²|²=P+2CQ，而且 P≤0 且 Q≤0 等价于每个非零 k 都满足 Aₖ=Cvₖ²。不使用 SIC 假设。

This extends the proof mechanism outside exact SICs and replaces many phase equations by two aggregate conditions. Keeping the converse distinguishes a useful characterization within the ansatz from a sufficient condition alone.

该恒等式把证明机制推广到非精确 SIC，并用两个聚合条件替代一组相位方程。保留逆向推论，才能得到 ansatz 内的准确等价关系，而不只是充分条件。

## Proof contribution and credit / 证明贡献与署名

Formalize the finite Fourier autocorrelation identity, reflection/midpoint reindexing and the complete square expansion. Prove both directions of the aggregate equivalence, using oddness to permute the nonzero shifts.

需要形式化有限 Fourier 自相关恒等式、反射及中点重编号，并完整展开平方误差。利用奇数维数对非零移位的置换，证明聚合等价关系的两个方向。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. Supply the exact error identity without a SIC assumption, together with both directions of its aggregate criterion. Request #849 uses the identity component for quantitative stability.

编辑建议：这一组的精确供应恒等式：同时保留平方误差恒等式和聚合条件的正反两向；849的均方稳定性直接使用恒等式部分。

Prerequisites: Finite Fourier autocorrelation, conjugate reflection and nonnegative square sums; ZMod reindexing, finite complex sums, real parts and normSq expansions.

数学背景：有限Fourier自相关；复共轭反射与中点重排；非负平方和和充要条件。Lean 背景：ZMod置换重索引；有限复数和取实部；normSq展开与非负和。

Effort: A complete exact identity and equivalence; a theorem requiring a SIC premise does not discharge this target.

工作性质：完整精确恒等式与iff；没有SIC前提，不能直接把既有SIC专用result当作完成。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先桥接既有Fourier自相关和反射定义，再证明实部投影与非零移位重排，最后展开平方并分别完成两个方向。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #848](https://github.com/the-omega-institute/trureturing-requests/issues/848). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #848](https://github.com/the-omega-institute/trureturing-requests/issues/848)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-848/Solution.lean`, with optional helpers under `proofs/request-848/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-848/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-848/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `5554f518dda866c1c45010cc06e278e75de2b061974fb37f26970dace32caa5a`.
- [Current author-side proposal](../../preparation/request-848/proposal.json) and [compatibility change record](../../preparation/request-848/compatibility-revision.json). The [original proposal](../../preparation/request-848/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-848/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-848/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-848/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `9686209d9730d7919f8a0507295ec52adcc8ed1e5d1adcf15d563241d1daa422`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-848/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
