# Full matched native regression

Exactly the unchanged original regression51 + previous heldout-v3 16 =67 existing oracles (49 valid,18 reject), identical order/context/fields for flat-opt,typed,spans. Dataset cases and per-contract fixtures are copied value-for-value; no goldens rewritten. Production original Flat is not this optimized Flat baseline: its full native51 remains unmeasured.

Run the existing runner with `--stage full-regression --output /fresh/path`:all3 optimized contracts×67=201 NEW native attempts, followed by separate optimization-extras2×3=6 NEW attempts. No saved old-version output substitution, no retries or parallel model processes. Heldout-next-20 is sealed but not included. Native inputs/raw JSON/draft/error/token/latency/memory/context/build provenance are retained by the existing Lab. All failed/partial generations remain explicit.

Current contracts:flat-opt-v3 unchanged,typed-v6 (calendar interval cannot use clockless elapsed GBNF branch),spans-v5 unchanged. System prompts/model/runtime/inference config unchanged. Typed fix is a narrow GBNF correction justified by third-run weeks/days missing-time failures. Spans third-run timeouts are unresolved runtime failures, not attributed to Swift semantic parsing; do not extend timeout or retry silently. No architecture rewrite or fourth optimization iteration.

Expected duration40–90min for207 attempts, scaling second337s/third686s per30 under variable machine conditions. Compilation/checks are outside recorded inference latency. Quality failures do not stop later contracts; setup/incomplete protocol failures do, preserving partial results.

Verified before launch:Swift6 strict-concurrency self-tests pass including RED→GREEN calendar/elapsed grammar regression. All3 fixture67=49PASS/18SAFE; separate extras2=2PASS each.40 Python tests pass, including exact201+6 serial protocol and preflight-failure stop. Job first compiles/checks204 pinned GBNF grammars without GGUF; if that gate fails, no native generation occurs and exit2 is retained. The agent does not wait for this background gate or inference/CI.
