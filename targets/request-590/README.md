# Signed logarithmic coefficients and sharp quotient tests / 带符号对数系数与尖锐商分类

Status: **ready** in this registry. The [independent source audit](../../preparation/request-590/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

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

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-590/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-590/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-590/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/590
Target: request-590
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #590](https://github.com/the-omega-institute/trureturing-requests/issues/590).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `d491afb2f0cf6edbb9a454bf42de1298680d1385540bf74fc4e83aa4139f5504`.
- [Current author-side proposal](../../preparation/request-590/proposal.json) and [compatibility change record](../../preparation/request-590/compatibility-revision.json). The [original proposal](../../preparation/request-590/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-590/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-590/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-590/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `865bcc70619cbafb2eba6c6cbc81a85eb30fe1e48045f250c5701c73fbaf32b5`. Later canonical edits require renewed source review.
- [tebni-note.tex](../../preparation/request-590/sources/tebni-note.tex): v2, Section 5, Corollary 8 and full proof; Section 2 coefficient sum, Section 3 quotient proof, and Theorem 1 residual arithmetic. SHA-256 `b70dd62696c2ed312c04f28c3f09478ff306851e85d686f547122e82d1465100`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
