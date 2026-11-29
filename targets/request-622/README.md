# Reduced denominators determine minimal eventual recurrence order / 约分分母决定最终递推最小阶数

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

Let F=N/D in Q[[X]], with coprime rational polynomials N,D and D(0)=1. Every eventual homogeneous constant-coefficient recurrence of order at most r gives a normalized polynomial R of degree at most r, and D divides R. Therefore r≥degree D. The recurrence from D holds eventually and attains the minimum degree D, including degree zero for polynomial series.

设 F=N/D 为有理系数形式幂级数，N、D 为互素多项式且 D(0)=1。任意最终成立、阶数至多 r 的齐次常系数递推，都给出常数项为 1、次数至多 r 的递推多项式 R，而 D 必整除 R。因此 r≥deg D；D 本身给出的递推最终成立并达到最小阶数 deg D，其中多项式级数的最小阶数为零。

An annihilating recurrence from a transfer matrix need not have the least order. Reducing the generating function identifies that order exactly, while allowing arbitrary finite exceptional prefixes and nonproper rational expressions.

转移矩阵给出的消去递推未必阶数最小。约分后的生成函数分母精确确定最终递推的最小阶数，同时允许任意有限前缀例外和分子次数不小于分母的情形。

## Proof contribution and credit / 证明贡献与署名

Connect the explicit coefficient recurrence with eventual polynomiality of R·F, apply coprimality to force D|R, and prove the denominator recurrence itself. This reusable algebraic theorem should replace repeated minimality arguments for individual enumerations.

将显式系数递推与 R·F 最终成为多项式联系起来，再由互素性推出 D 整除 R，并证明分母递推本身成立。该可复用代数定理能替代各个枚举问题中重复的最小性论证。

The general argument is written in the final paragraph of Proposition 3’s proof in Haobo Ma and Wenlin Zhang’s note. R. H. Hardin authored the motivating OEIS recurrence. The rational-function recurrence principle is standard algebra; this preparation claims no new mathematical priority.

一般论证写于 Haobo Ma 与 Wenlin Zhang 论文命题 3 证明的末段，动机中的 OEIS 递推由 R. H. Hardin 提出。该有理函数递推原理属于标准代数，不主张新的数学优先权。

## Preparation route / 准备路线

Editorial priority: `start_here`. Separate the reusable algebra from the source's transfer matrices: eventual recurrence makes R·F polynomial, coprimality forces D to divide R, and taking R=D attains the minimum order.

编辑建议：把代数论证从实例转移矩阵中抽离：最终递推使RF为多项式，互素性给出D|R，随后同时得到下界和达到。可用于原文三个宽六生成函数。

Prerequisites: Polynomial coprimality, Bezout and eventual recurrences; Polynomial/PowerSeries embeddings, coefficient convolution, natDegree and IsLeast.

数学背景：多项式互素与Bezout；形式级数有限卷积；最终成立的递推。Lean 背景：Polynomial与PowerSeries嵌入；coeff卷积有限和；IsCoprime整除及natDegree；IsLeast。

Effort: A focused algebraic theorem without rebuilding the large transfer matrix; zero order, polynomial series and finite exceptional prefixes remain part of the proof.

工作性质：集中代数定理；不需要重建大转移矩阵，但需完整处理零阶、多项式级数和有限异常前缀。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先证明显式最终递推等价于R*F最终系数为零，再在Q[X]中用Bezout推出D|R，最后取R=D。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #622](https://github.com/the-omega-institute/trureturing-requests/issues/622). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #622](https://github.com/the-omega-institute/trureturing-requests/issues/622)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-622/Solution.lean`, with optional helpers under `proofs/request-622/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-622/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-622/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `8ef32e9d53b44537a74717a64a06ffe6f3e8672f6ff509635b16f635619f26b1`.
- [Current author-side proposal](../../preparation/request-622/proposal.json) and [compatibility change record](../../preparation/request-622/compatibility-revision.json). The [original proposal](../../preparation/request-622/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-622/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-622/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-622/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `37011fa75f32cfd54f41d110a7cd3d896601107e8b3af135e075671b127213f1`. Later canonical edits require renewed source review.
- [hardin-note.tex](../../preparation/request-622/sources/hardin-note.tex): v4, Section 3, Proposition 3 proof, final paragraph; complete general rational-series minimality argument. SHA-256 `5d1a6fe3c9414b54c367354224d92cc50c196063293e095ee3117adf7c851d97`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
