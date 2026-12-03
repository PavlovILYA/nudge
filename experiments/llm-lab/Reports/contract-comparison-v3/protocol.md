# Frozen v3 protocol (before inference)

Hypotheses: Typed examples plus source-aware structural alternatives will reduce incorrect `none` selection and unspoken preferences. Spans examples plus nonempty/source-bound temporal/control candidates will reduce hallucination and missing roles. Neither hypothesis promises success or superiority over Flat.

The contracts are typed-v3 and spans-v3. No new native output was consulted while developing them. The 16-case held-out dataset was independently sealed with SHA256 `2c4eb4c6438279eec41ddab395d80e90ac2de71bc4fa4fabf54bbf48bddf37f3`; the implementer did not read its phrases/oracles before freezing prompts. Its 8 valid and 8 rejection goldens must not change after generation. Original51 are unchanged.

Run order, entirely serial:

1. Original smoke8: new Typed v3 then Spans v3; Flat/v2 values come from explicitly labelled saved evidence.
2. Held-out16: new Flat, Typed v3, Spans v3.
3. Original regression51: new Typed v3 then Spans v3, including the eight repeated smoke IDs as distinct attempts. No automatic retries or selective regeneration.

Total planned new runtime requests: 166 (16 +48 +102). Every CLI process verifies the same GGUF/framework, uses one cold model load then warm reuse within its block, and retains the production 60-second per-request deadline. Fixed order/cache/thermal effects remain limitations. Compilation, checksum verification and request serialization are not inference latency. Exact prefill/generation/total/runtime memory metrics remain available per attempt. Fast rejection is not a successful task.

`run-v3.py` creates distinct stage/contract/timestamp+UUID directories and stops technical/incomplete suites without deleting partial JSONL. It continues quality failures, which are research outcomes. Original JSONL is flushed after every completed attempt. Exact system/user/GBNF requests are written before inference. Build-info contains actual sourceCommit/sourceDirty/source hashes, fixed configuration, audited CPU adapter hash and unchanged scoring prefix hash. New source changes after this freeze require v4 or an explicitly new minor experiment; existing v3 evidence must never be replaced.

GBNF restricts structure from the source only. Typed leaves clock values, calendar days, intervals, English weekday values and titles to Qwen; reject stays possible. Spans bounds trustworthy temporal/control candidates with a small regex inventory and leaves action extraction to Qwen. Ambiguous clauses stay whole; unknown expressions remain nonempty source text subject to strict grounding/parser rejection. No O(n²) substring enumeration, oracle lookup, computed dates in grammar, or Flat fallback exists.

Resolvers remain strict. Reproduced v2 defects have new checks for zero source intervals, multiple source calendar/clock clauses, and unsupported temporal phrases left inside an action. The year-in-action false clock candidate was reproduced during independent pre-native review and corrected by bounding clock numerals separately. No calendar vocabulary expansion was made.

Historical exact v2 requests are independently reconstructed at pinned git 2e0c0de in `legacy-v2-requests/`, with helper/source proofs; they are metadata reconstruction, not new inference. All prior v1/v2 files remain byte-identical. v2 can still run from that SHA in its own worktree.

Before inference: 51 fixtures per contract (41 PASS +10 SAFE_REJECTION each), strict/Unicode/overlap/unknown/duplicate-condition checks, 34 Python provenance/history/statistics tests, 153 actual generated GBNF parser checks plus five negative engine controls. CI also compiles exact Foundation contract sources for arm64 iOS26; experimental files never enter the shipping target. Flat/application/version/model/runtime/oracles remain frozen.
