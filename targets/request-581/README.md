# Glaisher’s binomial congruence modulo a prime cube / Glaisher素数立方二项式同余

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every positive integer n and prime p≥5, binom(np,p)≡n modulo p³, including p dividing n. This is a congruence, so equality of the least nonnegative remainder with the integer n needs the additional range n<p³.

对每个正整数 n 和素数 p≥5，均有 binom(np,p)≡n（模 p³），其中包含 p 整除 n 的情形。这是同余断言；若要最小非负余数与整数 n 本身相等，还必须要求 n<p³。

The remainder-range observation produces many exceptional primes but cannot exclude larger ones. Glaisher’s congruence supplies exactly that exclusion and is the arithmetic input for exact counts and sharp prime-cube thresholds.

仅用余数范围能构造许多异常素数，却无法排除更大的素数。Glaisher 同余恰好提供这种排除，是精确计数与尖锐素数立方阈值的核心算术输入。

## Proof contribution and credit / 证明贡献与署名

Formalize the all-n prime-cube congruence, retaining nonunit n. Reuse existing binomial and modular arithmetic infrastructure; a proof only modulo p or one dividing by n would leave the requested statement incomplete.

形式化对全部正整数 n 成立的素数立方同余，保留 n 在模 p 下不可逆的情形。可复用二项式和模运算库；只证明模 p 版本或在证明中除以 n 均不足以覆盖目标。

This is Glaisher’s 1900 theorem, reproved self-containedly by Haobo Ma and Wenlin Zhang in Lemma 2. Straub’s 2011 account records the attribution and stronger Ljunggren context. T. D. Noe posed the later sequence growth observation; no new theorem priority is claimed.

这是 Glaisher 于 1900 年已证明的定理，Haobo Ma 与 Wenlin Zhang 在引理 2 中给出自足重证；Straub 的 2011 年文章记录其归属和 Ljunggren 推广背景。后来的数列增长观察由 T. D. Noe 提出，不主张新的定理优先权。

## Preparation route / 准备路线

Editorial priority: `deep`. Glaisher's classical prime-cube congruence supplies the nontrivial large-prime direction in the exact remainder classification. The inspected weaker growth theorem uses only the remainder range and cannot supply it.

编辑建议：原文精确余数分类的非平凡大素数方向依赖此经典同余；既有弱增长定理仅用余数范围，不能供应它。

Prerequisites: Harmonic-sum congruences modulo primes and prime squares; Modular units, coprime denominators, binomial products and control of higher terms.

数学背景：Wilson之外的调和和同余；模p和模p²的单位运算；二项式乘积。Lean 背景：ZMod/局部模单位；分母互素与同余提升；有限乘积的高次项控制。

Effort: A complete classical congruence with substantial modular infrastructure; do not divide by n or reduce the conclusion to modulus p.

工作性质：经典完整同余；短书面证明需要较多模算术结构，不能除以n或只证明模p。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先在模p的单位中做倒数平方和，再提升调和和到模p²，最后截断二项式乘积到模p³并保留p|n。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #581](https://github.com/the-omega-institute/trureturing-requests/issues/581). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #581](https://github.com/the-omega-institute/trureturing-requests/issues/581)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-581/Solution.lean`, with optional helpers under `proofs/request-581/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-581/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-581/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `f0836a78c143663ec6ded4fc79dd3df590308d5ebbe0abfc6f6f3d90f592bf0b`.
- [Current author-side proposal](../../preparation/request-581/proposal.json) and [compatibility change record](../../preparation/request-581/compatibility-revision.json). The [original proposal](../../preparation/request-581/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-581/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-581/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-581/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `2971ae0c01d34148dcfe1379a5a449b76180f143298310004c706a4952892ff9`. Later canonical edits require renewed source review.
- [noe-note.tex](../../preparation/request-581/sources/noe-note.tex): v2, Section 2, Lemma 2 (Glaisher) and complete self-contained proof; Section 1 explains congruence versus literal remainder. SHA-256 `42efb1aba884102f83438652705a44b0cf7dc73db4c955561010a0f912d0ae73`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
