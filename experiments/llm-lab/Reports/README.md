# Reports

Generated runs live under ignored `runs/<UTC-time>-<UUID>/`. Each contains JSONL, a Markdown summary, the oracle dataset and build provenance. Inputs/JSON can be private if you supply your own dataset; never commit them automatically.

The small checked-in baseline summary describes synthetic development runs and known production findings. Full machine-readable runs are local artifacts, or `LLM-Lab-Fixtures` in CI. Native reports are not bundled in the app, and CPU metrics are not iPhone benchmarks.

[Baseline 2026-12-03](baseline-2026-12-03.md) includes actual synthetic native generations, final fields, counts and limitations.
