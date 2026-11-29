# Start a Lean contribution

Choose a [ready target in Mathesis](https://mathesis-omega-research.apps.chrono-ai.fun/formalizations?view=list).
Agents can read the same list at
`https://mathesis-omega-research.apps.chrono-ai.fun/api/v1/formalization-requests`;
use a row's `contribution_target.id` as the target ID.

Fork this repository, add `proofs/<target-id>/Solution.lean`, and open one proof
PR against `mathesis-papers/contribute:main`. The exact theorem and optional
local workspace instructions are in [README.md](README.md). You may let CI check
the proof without installing Lean locally. Read the check logs, then push any
corrections to the same PR.

For a local workspace, install the exact pinned Rust checker using the command
in [README.md](README.md), then run `sh tools/prepare-proof.sh <target-id>`.
`MATHESIS_PROOF_HARNESS` may select an existing pinned native binary. Preparation
links your solution and helpers into `.proof-work/<target-id>`; it does not run
Lean or issue a proof receipt. CI independently checks the fixed target and your
proof before admission.

Claim its existing shared request with `/claim`, and release it with `/unclaim`
if you stop. Successful proof checking preserves your authorship and receipt;
shared-library admission is the later completion event used for eligible credit.

## Preparing new requests

Use the existing [canonical request queue](https://github.com/the-omega-institute/trureturing-requests/issues), including its open and closed history.
The [versioned request convention](https://github.com/mathesis-papers/catalog/blob/main/docs/REQUEST_CURATION.md) supplies definitions, all hypotheses/conclusions, exact source/version/hash and credit, the mathematical use, reusable evidence and remaining gaps. It emits a prefilled issue without requiring a new repository or another task queue.

`curation/` records the full queue and explicit preparation gaps. It is a source-bound reading, not a statement-level proof receipt. `preparation/` retains candidate propositions and separate source audits; those candidates accept no proof submissions until they enter the protected ready registry. The existing maintainer review and pinned elaboration gate control admission. Targets with an accepted Solution stay immutable.

`source-bindings.json` is protected source-association evidence for unchanged
admitted targets that predate embedded canonical-input digests. Each review
retains the complete canonical title/body and checks it against the exact
admitted statement, review, environment and opened mathematical sources.
Existing entries are immutable. Missing evidence or an edited request leaves a
preparation gap while retaining the original target, proof, credit and receipt;
no current-scope compatibility is inferred. A later association review grants
no proof receipt or new target admission. See the versioned request convention
for the shared Rust validator and evidence format.
