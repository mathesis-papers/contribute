# Variable shifts in Hanna-type power recurrences / 变量移位下的Hanna型递推

Status: **ready** in this registry. The [independent source audit](../../preparation/request-570/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For arbitrary integers c and t_n and a positive schedule m_n coprime to n!, the shifted diagonal equations coefficient_n(V^(m_n))=m_n t_n coefficient_(n−1)(V^(m_n)), n≥2, with V_0=1,V_1=c have one rational solution, which is integral and has logarithmic coefficient_(n−1) divisible by m_n. In particular the one-based nth-prime source with c=t_n=1 is uniquely determined over Q and has the asserted prime divisibility.

任取整数 c、整数序列 t_n 及满足 m_n>0、gcd(m_n,n!)=1 的指数序列，条件 V_0=1、V_1=c 与对 n≥2 的等式 [x^n]V^(m_n)=m_n t_n[x^(n−1)]V^(m_n) 唯一确定有理系数解，该解为整系数，且其对数导数 n−1 次项被 m_n 整除。特别地，c=t_n=1、m_n 为第 n 个素数时，原始移位级数在有理系数范围内唯一，并满足素数整除性。

A feedback term in the recursion need not destroy integrality: its right side depends only on earlier coefficients. Formalizing this avoids conflating uniqueness over integers with the stronger rational uniqueness needed by the generating-function definition.

递推右端仅使用已经确定的系数，因此这种反馈移位仍保持整性。形式化可明确区分整数解唯一与生成函数定义所需的有理解唯一，并揭示任意整数移位都可适用的机制。

## Proof contribution and credit / 证明贡献与署名

Generalize the fixed-prime integer construction to arbitrary slopes, integer shifts and coprime schedules, then identify the rational fixed source with its integral lift. Existing fixed-prime divisibility should be reused rather than credited again.

将固定素数指数的整系数构造推广到任意初始斜率、整数移位和互素指数序列，并将固定源的有理解与整数提升对应。已有固定素数整除性应复用并保留原贡献署名。

Corollary 6 and its written proof are by Haobo Ma and Wenlin Zhang, for sequence questions posed by Paul D. Hanna. The fixed-prime integral construction and divisibility already have trureturing code; their original contributors retain credit.

书面推论 6 及证明由 Haobo Ma 与 Wenlin Zhang 给出，数列问题由 Paul D. Hanna 提出。固定素数的整系数构造和整除性已有 trureturing 代码，保留其原贡献者署名。

## Preparation route / 准备路线

Editorial priority: `next`. Reuse request #565's triangular construction method and request #563's congruence for feedback depending only on earlier coefficients, then include rational uniqueness for the fixed-prime specialization.

编辑建议：复用565的三角构造方法和563的同余，把只依赖早先系数的反馈项放进递推，并补足固定素数源在Q中的唯一性。

Prerequisites: Feedback in triangular recurrences and prescribed-diagonal congruences; Local coefficient dependence, rational uniqueness, integral lifting and formal derivatives.

数学背景：三角递推的反馈项；指定对角项同余；固定素数日程。Lean 背景：系数局部依赖；形式级数有理唯一性；整数提升与导数。

Effort: A construction extension after the suppliers; retain arbitrary coprime positive composite exponents, signed c and shifts, and the fixed-source first index.

工作性质：供应构造机制后的推广；任意正合数指数、带符号c/t_n以及固定源n=1均保留。

Recorded source proof inputs or construction reuse: #565. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：把第n步右端写成t_n*[x^(n−1)]B_n^m_n，证明它只依赖已有系数，再复用整数构造与对数导数同余。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Read the [exact fixed statement](Target.lean), its definitions and all quantified cases above. Follow the [contribution instructions](../../CONTRIBUTING.md) using GitHub's web editor or a fork:

1. Coordinate and claim the [existing shared request #570](https://github.com/the-omega-institute/trureturing-requests/issues/570) with `/claim`; use `/unclaim` if you stop.
2. Fork this repository and add `proofs/request-570/Solution.lean` with `import Target` and `theorem wishpool_solution : wishpool_target_prop := by ...`. Optional helper modules go under `proofs/request-570/Modules/`. Prove the complete fixed proposition.
3. Open a PR against `mathesis-papers/contribute:main` changing only that solution and its helpers. CI checks the proof in the pinned environment; local Lean is optional. Read the actual check output and push corrections to the same PR.

先阅读[精确固定命题](Target.lean)、上述定义及所有量词情形，再按[贡献步骤](../../CONTRIBUTING.md)使用 GitHub 网页编辑器或 fork：

1. 在[已有共享请求 #570](https://github.com/the-omega-institute/trureturing-requests/issues/570)协调并用 `/claim`认领；停止时用 `/unclaim`释放。
2. Fork 本仓库，在 `proofs/request-570/Solution.lean` 中导入 `Target`，给出完整 `wishpool_solution : wishpool_target_prop` 证明；辅助模块仅放在 `proofs/request-570/Modules/`。
3. 向 `mathesis-papers/contribute:main` 提交只修改该证明及辅助模块的 PR。无需本地安装 Lean，可由 CI 在固定环境检查；根据实际日志修正并推送到同一 PR。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `23f97850294955011fede6db9995e4b1ec3690ee561c11b75e5df8317fde0cb7`.
- [Current author-side proposal](../../preparation/request-570/proposal.json) and [compatibility change record](../../preparation/request-570/compatibility-revision.json). The [original proposal](../../preparation/request-570/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-570/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-570/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-570/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `87939e54676a9883a8cf7b391a5a6c1d2178853e462c15193504716d4e37c6a7`. Later canonical edits require renewed source review.
- [hanna-note.tex](../../preparation/request-570/sources/hanna-note.tex): v2, Section 4, Corollary 6 and its proof; Section 3 triangular construction and prescribed-diagonal corollary. SHA-256 `af660481b6cb99024d7a9489053464bde2e1b2ad22324642ec495de9eabda061`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
