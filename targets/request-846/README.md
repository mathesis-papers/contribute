# The even-dimensional obstruction for the cyclic almost-flat ansatz / 循环几乎平坦ansatz的偶维障碍

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every even cyclic dimension d≥2, no vector with the stated almost-flat reflection ansatz becomes a Weyl–Heisenberg SIC fiducial on normalization.

对每个偶数循环维数 d≥2，满足指定几乎平坦反射条件的向量，经归一化后都不可能成为 Weyl–Heisenberg SIC fiducial。

This makes the parity boundary of the overlap argument explicit. It restricts this cyclic ansatz and does not rule out the different tensor-product constructions in dimensions 4p.

该结论准确说明重叠论证的奇偶边界，限制的是这里的循环坐标 ansatz，不排除维数 4p 中采用另一张量积 ansatz 的构造。

## Proof contribution and credit / 证明贡献与署名

Carry the same aggregate Fourier identity into even dimension. The unique nonzero half-period has Aₕ=L and a negative squared phase; compare its contribution with the other d−2 terms to obtain the strict contradiction.

需要把同一个 Fourier 聚合恒等式用于偶数维数。非零半周期 h 的 Aₕ=L 且平方相位为负；将其与其余 d−2 项的上界比较，得到严格矛盾。

Fabián Caro Pérez, Victor Gonzalez Avella and Dardo Goyeneche proved that real fiducial states covariant under the standard Weyl–Heisenberg group do not exist in any even dimension (Mutually unbiased frames, Quantum 6 (2022), 851, Proposition 7; DOI:10.22331/q-2022-11-03-851). The present cyclic almost-flat obstruction is a consequence: −iv has conjugate-reflected coordinates, its unitary discrete Fourier transform is real, and the Fourier transform permutes standard Weyl displacements up to scalar phases, preserving SIC. Haobo Ma (Chrono AI, Singapore) and Wenlin Zhang (NUS and Chrono AI, Singapore) also give the direct aggregate proof in their version-2 note. Bengtsson and Grassl posed the distinct odd-dimensional overlap conjecture; Appleby–Dang–Fuchs supplied the quartic Fourier criterion. Existing Lean authors retain their credit. This target formalizes a known consequence and claims no new mathematical discovery.

Fabián Caro Pérez、Victor Gonzalez Avella 与 Dardo Goyeneche 在 Mutually unbiased frames（Quantum 6，2022，851）命题 7（DOI:10.22331/q-2022-11-03-851）证明：标准 Weyl–Heisenberg 群协变的实 fiducial 在任何偶数维都不存在。这里的循环几乎平坦障碍是该既有定理的推论：−iv 满足共轭反射关系，其酉离散 Fourier 变换为实向量；Fourier 变换将标准 Weyl 位移按标量相位置换，因而保留 SIC 条件。Haobo Ma（Chrono AI，新加坡）与 Wenlin Zhang（NUS 与 Chrono AI，新加坡）还在第二版 note 中给出直接聚合证明。Bengtsson 与 Grassl 提出的是另一项奇数维重叠猜想；Appleby–Dang–Fuchs 提供四次 Fourier 判据，已有 Lean 作者保留署名。本任务形式化已有推论，不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. The half-period provides a precise even-dimensional boundary using Fourier suppliers that do not assume odd dimension. Retain the 2022 real-fiducial attribution separately from the note's direct cyclic argument.

编辑建议：半周期给出明确的奇偶边界，且可复用不要求奇数维的Fourier前置引理。先行2022实fiducial结果署名已修订并经当前审计绑定支持；它适合作为熟悉本组定义后的范围桥接。

Prerequisites: Half-periods in even cyclic groups and Fourier aggregate bounds; ZMod counting, squares of purely imaginary unit numbers and strict real inequalities.

数学背景：偶数循环群半周期；Fourier聚合与实部上界；先行实fiducial定理的范围。Lean 背景：ZMod偶维半周期计数；单位模纯虚数平方；有限项实部界和严格不等式。

Effort: A parity boundary for the cyclic ansatz, with prior-source credit; it does not assert nonexistence of general even-dimensional SICs.

工作性质：已知数学的奇偶边界桥接；范围限于循环ansatz，不是一般偶维SIC不存在。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：复用不要求奇数维的前置Fourier引理，单独处理唯一非零半周期并证明严格矛盾；保留2022实fiducial结果与Ma/Zhang直接聚合证明的不同署名。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #846](https://github.com/the-omega-institute/trureturing-requests/issues/846). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #846](https://github.com/the-omega-institute/trureturing-requests/issues/846)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-846/Solution.lean`, with optional helpers under `proofs/request-846/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-846/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-846/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `2a6d5b65187e50a37a235d28a268d8fbcc1cef08cf732b257debd3d60c64202f`.
- [Current author-side proposal](../../preparation/request-846/proposal.json) and [compatibility change record](../../preparation/request-846/compatibility-revision.json). The [original proposal](../../preparation/request-846/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-846/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-846/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-846/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `2c4352868e1188613bee7579b6aa703933befeb393c39656ef8ce22165c003ad`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-846/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
