# General spin quadrupole normalization / 一般自旋四极矩归一化

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For any finite-dimensional Hermitian spin representation with cyclic su(2) commutators and Casimir C=j(j+1), the symmetric traceless quadrupoles Qₐᵦ=(JₐJᵦ+JᵦJₐ)/2−(C/3)δₐᵦI satisfy ΣₐᵦQₐᵦ²=C(4C−3)I/6. At spin zero and one-half the sum is zero, so no normalization divides by that scalar.

对满足循环 su(2) 对易关系、Casimir 为 C=j(j+1) 的任意有限维 Hermitian 自旋表示，定义对称无迹四极矩 Qₐᵦ=(JₐJᵦ+JᵦJₐ)/2−(C/3)δₐᵦI，则 ΣₐᵦQₐᵦ²=C(4C−3)I/6。自旋零和二分之一时该和为零，不允许暗中除以此归一化标量。

This identity gives an exact trace-preserving normalization for quadrupole Kraus channels in every spin representation. It separates general algebra from the particular spin-four counterexample.

该恒等式为任意自旋表示中的四极矩 Kraus 信道给出精确的保迹归一化，并把通用代数与具体自旋四反例分开。

## Proof contribution and credit / 证明贡献与署名

Derive the double-commutator identity, reduce ΣₐJₐJᵦJₐ to (C−1)Jᵦ, expand the symmetric products and subtract the scalar trace part. Keep the zero cases without a hidden positivity or invertibility assumption.

需要推出双重对易子恒等式，把 ΣₐJₐJᵦJₐ 化为 (C−1)Jᵦ，展开对称乘积，再减去标量迹部分。必须保留零值边界而不添加隐藏的正性或可逆性假设。

The written Cartesian proof is Lemma 1 of the version-4 note by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI). The spin-four counterexample was reconstructed from pre-existing upstream Lean work; this algebraic target does not reassign its authorship or claim a new counterexample.

笛卡尔坐标证明见 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第四版论文的引理 1。自旋四反例来自已有上游 Lean 工作的重构；本任务不重新分配该见证的署名，也不宣称新的反例。

## Preparation route / 准备路线

Editorial priority: `start_here`. A focused noncommutative-algebra preparation route: general Casimir identities supply quadrupole Kraus normalization independently of a particular spin counterexample. The source audit supports the preserved original draft; this revision requires audit rebinding.

编辑建议：一般Casimir代数可从特定自旋反例中抽离，供应四极矩Kraus归一化。独立审计已支持所保留的原始候选；本次修订仍待独立复核和审计重新绑定；可作为偏矩阵代数的集中准备入口，仍须实际编译与protected准入。

Prerequisites: su(2) commutators, Casimir identities and Hermitian quadratic tensors; Noncommutative matrix expansion, finite triple sums and real/complex scalar conversions.

数学背景：su(2)对易子与Casimir；非交换多项式展开；Hermitian二次张量。Lean 背景：Matrix环与非交换恒等式；有限三指标求和；实/复标量与Hermitian。

Effort: Finite algebra and index sums; retain the zero scalar at spin zero and one-half rather than dividing by it.

工作性质：书面论证集中于非交换代数和有限指标求和；必须保留自旋0与1/2的零标量边界，不能隐含除以该标量。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先推导双重对易子恒等式，再化简sum J_a J_b J_a并展开对称无迹二次式；始终保留自旋0与1/2的零标量。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #251](https://github.com/the-omega-institute/trureturing-requests/issues/251). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #251](https://github.com/the-omega-institute/trureturing-requests/issues/251)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-251/Solution.lean`, with optional helpers under `proofs/request-251/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-251/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-251/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `4500db7e4d2bda11c8ef6e5f118ae22e0f7bd02f7598385f529bc79ffffd130c`.
- [Current author-side proposal](../../preparation/request-251/proposal.json) and [compatibility change record](../../preparation/request-251/compatibility-revision.json). The [original proposal](../../preparation/request-251/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-251/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-251/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-251/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `74ba57ad89c36db1f7d0f832b5d5d5f24dd36237b289eda2cda28ce2e0131372`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-251/sources/note.tex): Version-4 note, Section 2 Lemma 1 normalization and complete double-commutator proof. SHA-256 `a1a8ce59025f1aae5647ac478ca77d4937f808dd35814cc4d5af75e273119096`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
