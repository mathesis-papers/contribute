# Request #97: bilingual reading of the accepted Pell-candidate target

This packet supplies the missing English/Chinese reading for the existing
[shared request #97](https://github.com/the-omega-institute/trureturing-requests/issues/97).
The accepted target is already ready. Its record, original mathematical review,
Lean statement, source binding, environment and proof history retain their
existing authority. This packet adds editorial source preparation through
catalog's existing `admitted_readings` interface.

The preparer has **not** written `audit.json`. A different root-dispatched source
worker must independently read the complete sources, check correspondence and
nonvacuity, and bind its own audit to the final proposal. Until that separate
audit is present and supported, `admitted_readings` skips this packet. Root owns
protected maintenance, CI regression and production readback. No new Lean proof,
verification receipt, completion or proof credit is supplied here.

## The exact mathematics / 准确的数学内容

Let $r_0=1$, $r_1=2$, and $r_{j+2}=4r_{j+1}-r_j$ for natural indices.
The fixed target requires all four conclusions:

1. $1310719\mid r_{65536}$;
2. $1<1310719$;
3. $1310719<r_{65536}$;
4. $r_{65536}$ is not prime.

定义自然数数列 $r_0=1$、$r_1=2$，并对每个自然数 $j$ 令
$r_{j+2}=4r_{j+1}-r_j$。需要同时证明：$1310719$ 整除 $r_{65536}$，
该因子大于 $1$、严格小于 $r_{65536}$，以及 $r_{65536}$ 不是素数。
这四项缺一不可。命题没有额外假设，也没有把同余证书当作前提。

The useful proof mechanism connects a small modular certificate to this exact
second-order recurrence. Set $w_e=r_{2^e}$; then $w_0=r_1=2$ and
$w_{e+1}=2w_e^2-1$. The source gives 17 residues modulo $1310719$ for
$e=0,\ldots,16$, ending at zero. Thus the certificate concerns
$w_{16}=r_{65536}$. A formal proof still has to establish that bridge to
`pellCandidate`; computing a residue for a separately defined sequence leaves
that inference unfinished. Positivity and strict increase show that natural
subtraction agrees with integer subtraction. The source's strict bound is

$$1<1310719<r_{16}=708158977<r_{65536}.$$

可复用的证明价值在于把有限模运算准确连接回原二阶递推，并证明因子确实是
真因子。令 $w_e=r_{2^e}$，则 $w_0=r_1=2$，
$w_{e+1}=2w_e^2-1$。原文列出从 $e=0$ 到 $e=16$ 的全部 $17$ 个余数，
最后为零；必须证明这里的 $w_{16}$ 就是原递推的 $r_{65536}$。
还需要证明各项为正且严格递增，使自然数减法不发生截断，并用上述严格界
推出真因子和非素性。特别注意：$r_{16}=708158977$ 与 $w_{16}=r_{65536}$
是不同的项。

The scope is one candidate. The target does not decide the existence or
infinitude of further Pell primes, prove the stronger historical search bound,
or include the other corollaries in the same manuscript. The factor itself need
not be proved prime. There is no limiting passage or empty range.

范围仅为这一个候选项。它不判断是否存在更多或无穷多个 Pell 素数，不证明
历史上更强的搜索界，也不包含同一论文中的其他推论。无需证明因子本身为素数。
这里没有极限过程或空范围情形。

## Original sources and credit

The complete English chapter, mathematical appendix and version-2 manuscript
were read at the immutable repository revision
`21752c11f028c2b5e224b10ee9406c9286b48fe9`. The original source bytes are in
`sources/`; `proposal.json` records every exact raw URL, original repository
path, locator and SHA-256. The manuscript has its complete proofs, coverage table
and bibliography and no external TeX input/include dependency.

- [Corollary 5 and its appendix proof](https://github.com/mathesis-papers/a320043-square-values-refutation/blob/21752c11f028c2b5e224b10ee9406c9286b48fe9/books/a320043-square-values-refutation/en/statements.md#candidate-factor)
  are copied unchanged as `sources/statements.md`.
- The [complete chapter](https://github.com/mathesis-papers/a320043-square-values-refutation/blob/21752c11f028c2b5e224b10ee9406c9286b48fe9/books/a320043-square-values-refutation/en/README.md)
  is copied unchanged as `sources/chapter.md`.
- The [complete original version-2 manuscript](https://github.com/mathesis-papers/a320043-square-values-refutation/blob/21752c11f028c2b5e224b10ee9406c9286b48fe9/versions/v2/manuscript/note.tex)
  is copied unchanged as `sources/note.tex`. Read Section 2, Corollaries 4–5
  and their proofs, plus the coverage discussion and bibliography.
- Version-2 `metadata.json` is retained byte-for-byte as `sources/metadata.txt`;
  its original filename and URL remain recorded. The complete original
  manuscript CC-BY-4.0 license and repository Apache-2.0 license are retained
  separately as `sources/CC-BY-4.0.txt` and `sources/repository-LICENSE.txt`.

Haobo Ma and Wenlin Zhang present the note and written certificate in
[version 2, DOI 10.5281/zenodo.24058057](https://doi.org/10.5281/zenodo.24058057).
Greathouse (2016) had already excluded this candidate by a stronger bound;
T. Andrews (2019) supplied the explicit factor. The manuscript explicitly says
Andrews's $v_{14}$ is its $r_{65536}$. Preserve these attributions and all
existing formal authorship. The source copyright is 2026 Haobo Ma and Wenlin
Zhang, with the manuscript licensed under CC BY 4.0. New bilingual explanatory
text is editorial preparation based on those sources.

Haobo Ma 与 Wenlin Zhang 的论文第二版给出该书面结果及证书。Greathouse
在 2016 年已经用更强的界排除了此候选项；显式因子归于 T. Andrews（2019）。
原文明确说明 Andrews 的 $v_{14}$ 对应这里的 $r_{65536}$。须保留这些先前贡献、
原文版权和已有形式化作者的署名；本双语说明没有宣称新的数学发现或 Lean 证明。

## Accepted identity and packet contents

The base checkout was clean `main` at
`f9c4ee251128630367ea9a7f816b6633d3fee833`. The packet's `target` object is an
exact copy of the accepted JSON object, including original review and `ready`
state, with its original JSON object bytes preserved inside `proposal.json`.
The packet's `Target.lean` is byte-identical to the accepted file and inline
Lean text. The accepted target digest is
`4e39f1c6167a2175ab3f6697e0e1204e02bd761d0557ee48940cd0e51a9ecfb9`.
The canonical target-record digest is
`fb9770f3fc8fa996d6b61fcdf6a9819caf020c343e7839b51fa1b6a2724d605c`.
The live public request title/body matched the existing protected source digest
`0830828d3399c63dcc083da8bd9c7e61dd473a9d0bc01abdebe7b71e642bac79`.

This packet uses the existing proposal field shape to carry an admitted reading.
The new-target schema/staging path requires `target.state=preparing`; it must
not be used to restage or readmit this existing target. Retaining `ready` here
preserves the accepted record exactly. The existing admitted-reading consumer
uses the matching canonical source digest, supported separate audit, admitted
target association and exact target digest. No schema, consumer or runtime
policy change is part of this packet.

`canonical-request.json` retains the public title/body and read-time state.
`proposal.json` contains the exact accepted target, all four source excerpts and
Lean fragments, bilingual statement/motivation/contribution/credit, immutable
sources and unchanged environment hashes. `source-map.json` records the preparer's
definition and clause mapping, dependencies, nonvacuity, strict boundaries,
indexing, scope and finite consistency checks. These preparer fields are inputs
for a different auditor's judgment; they are not independent approval.

The existing protected elaboration record at
`../target-elaboration-46297142980/proof-output/elaboration.json` includes this
exact target digest, Lean `leanprover/lean4:v4.35.0`, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`, unchanged dependency-file hashes
and the closed-Prop guard. It is target elaboration evidence, not a proof
receipt. Root will verify the hash correspondence and current CI regression.

## Checks and remaining independent work

The preparer checked that every excerpt is present in the attached full source,
all four Lean fragments occur in the unchanged target, source hashes match actual
public bytes, and canonical request, target-record, target-file and environment
digests agree with the existing protected records. A bounded arithmetic check
iterated the original recurrence modulo $1310719$ through index $65536$ and
independently iterated the doubling recurrence through $e=16$. All 17
powers-of-two positions agreed. A separate small-integer calculation gave
$r_{16}=708158977$. These computations support the reading; they do not replace
the recurrence proof, the independent semantic audit or Lean validation.

The next source worker must independently assess complete correspondence,
nonvacuity, every boundary and credit in both languages, and search for omitted
requested clauses. It must use the actual final proposal digest. Root then owns
maintenance review, unchanged-byte verification, existing CI and publication.
This finite assignment creates no Git/GitHub mutation, provider operation,
build, tool installation, new target, proof change or full-goal claim.
