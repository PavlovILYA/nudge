# Reports

Generated runs live under ignored `runs/<UTC-time>-<UUID>/`. Each contains JSONL, a Markdown summary, the oracle dataset and build provenance. Inputs/JSON can be private if you supply your own dataset; never commit them automatically.

The small checked-in baseline summary describes synthetic development runs and known production findings. Full machine-readable runs are local artifacts, or `LLM-Lab-Fixtures` in CI. Native reports are not bundled in the app, and CPU metrics are not iPhone benchmarks.

[Baseline 2026-12-03](baseline-2026-12-03.md) includes actual synthetic native generations, final fields, counts and limitations.

[Calendar action fix](calendar-action-fix-2026-12-03.md): the unchanged standard 51-case fixture suite now passes (41 PASS / 10 SAFE_REJECTION) and blocks CI on any future failure. The original baseline above is preserved as historical evidence. Reported bad model JSON still produces five FALSE_REJECTION outcomes and is checked separately by self-tests.

[Three-contract comparison v2](contract-comparison-v2.md): 51-case fixtures for all three formats and 24 actual Qwen smoke generations; complete raw responses, metrics, errors and explicitly superseded v1 evidence are checked in. Full native regression was not run.

[Contract comparison v3](contract-comparison-v3/comparison.md): frozen source-aware generation, original smoke history, independent heldout16, full native51 Typed/Spans, causal failures and [append-only history](history.md).

[Full native67 +separate extras](full-native-67/full67-20261203T215941Z-411024/summary.md):207 real attempts,192 completed,15 runtime timeouts; strict provenance, quality/safety/token/latency/memory tables and causal limits. Reporting only; sealed held-out20 not run.
