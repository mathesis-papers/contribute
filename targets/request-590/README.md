# Signed logarithmic coefficients and sharp quotient tests / 带符号对数系数与尖锐商分类

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For signed integers b,n, the factorial-scaled coefficients C_b(n,k) of (1−X)^(−n) log((1−X)/(1−bX)) are integers. For k≥1 their residue modulo k is (k−1)!(b^k−1), and for prime p their residue is 1−b. Every composite k≠4 divides C; p divides C_b(n,p) exactly when p divides b−1, while 4 divides C_b(n,4) exactly when b is odd. The quotient by p−1 is integral precisely when p=2, p≥7, b odd or n even, and every integral quotient has residue b−1 modulo p. The b=2 natural-row column-four and odd-row consequences are included.

对整数 b、n，(1−X)^(−n)log((1−X)/(1−bX)) 的阶乘缩放系数 C_b(n,k) 均为整数。对 k≥1，其模 k 余数为 (k−1)!(b^k−1)；在素数列 p 上余数为 1−b。每个非 4 合数 k 都整除对应系数；p 整除 C_b(n,p) 当且仅当 p 整除 b−1；4 整除第四列当且仅当 b 为奇数。除以 p−1 的商为整数当且仅当 p=2、p≥7、b 为奇数或 n 为偶数，且所有整数商模 p 的余数为 b−1。目标还显式包含 b=2 自然数行的第四列与奇数行后果。

The existing natural-row b=2 tests leave negative rows, other bases and the exact exceptional parity cases uncovered. A signed coefficient model ties all arithmetic assertions to the actual formal logarithm and exposes where the quotient integrality really fails.

已有 b=2 自然数行的检验没有覆盖负行、其他底数及精确的异常奇偶情形。带符号系数模型将所有算术断言联系到真正的形式对数，并准确说明商整性何时失败。

## Proof contribution and credit / 证明贡献与署名

Prove the bridge from the original series to the finite integer model, then the full modular formula and sharp divisor/quotient classifications. Reuse natural b=2 residue and even-row quotient results where applicable; do not omit the logarithmic model or the exceptional small primes.

先证明原始级数与有限整数和的对应，再证明完整同余公式和尖锐的整除、商整性分类。已有自然数行 b=2 的余数和偶数行商结果可复用，但不能略去形式对数模型或小素数例外。

The signed extension and written proof are Corollary 8 of Haobo Ma and Wenlin Zhang’s note. Peter Luschny and Mélika Tebni authored the OEIS source; Benyattou–Mihoubi and Fried are credited antecedents for the prime-residue slice. Existing natural-row Lean authors retain their credit; this task does not reassign earlier results.

带符号推广及书面证明是 Haobo Ma 与 Wenlin Zhang 的推论 8。OEIS 原条目由 Peter Luschny、Mélika Tebni 创作，素数余数切片的先行结果归于 Benyattou–Mihoubi 与 Fried；保留已有 Lean 作者署名，不重新分配既有成果。

## Preparation route / 准备路线

Editorial priority: `deep`. Complete the signed model, base dependence, fourth column and small-prime parity exceptions together. Reuse the inspected natural-row base-two slice while retaining every converse and exceptional case.

编辑建议：一个完整目标同时解决带符号模型、底数依赖、第四列以及小素数奇偶例外；直接复用已知自然行b=2切片，避免只完成容易的素数余数。

Prerequisites: Formal logarithms, signed binomial coefficients and factorial divisibility; PowerSeries.logOf, integer/natural conversions, Wilson/Fermat congruences and parity cases.

数学背景：形式对数与带符号二项式；阶乘整除；Wilson/Fermat与整数奇偶。Lean 背景：PowerSeries.logOf及逆；Int/Nat系数转换；分情况同余和整除iff。

Effort: A multi-part classification: the model bridge, reverse tests and all small-prime exceptions belong to one complete target.

工作性质：多部分完整分类；必须把模型桥接、反向判据和所有异常小素数一起保留。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先把实际形式对数系数与有限整数和桥接，核对n=0及负行，再分别处理模k、模p−1与p=2/3/5例外。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #590](https://github.com/the-omega-institute/trureturing-requests/issues/590). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #590](https://github.com/the-omega-institute/trureturing-requests/issues/590)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-590/Solution.lean`, with optional helpers under `proofs/request-590/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-590/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-590/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `d491afb2f0cf6edbb9a454bf42de1298680d1385540bf74fc4e83aa4139f5504`.
- [Current author-side proposal](../../preparation/request-590/proposal.json) and [compatibility change record](../../preparation/request-590/compatibility-revision.json). The [original proposal](../../preparation/request-590/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-590/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-590/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-590/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `865bcc70619cbafb2eba6c6cbc81a85eb30fe1e48045f250c5701c73fbaf32b5`. Later canonical edits require renewed source review.
- [tebni-note.tex](../../preparation/request-590/sources/tebni-note.tex): v2, Section 5, Corollary 8 and full proof; Section 2 coefficient sum, Section 3 quotient proof, and Theorem 1 residual arithmetic. SHA-256 `b70dd62696c2ed312c04f28c3f09478ff306851e85d686f547122e82d1465100`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
