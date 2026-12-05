# chat-heldout-400 results

No inference performed by this aggregation. See summary.json for category/negativeKind and mean/median/p95 timing/token/memory metrics.

| Contract | PASS | SAFE | FR | WA | UNEXPECTED | RUNTIME |
|---|---:|---:|---:|---:|---:|---:|
| deterministic-spans-v1 | 125 | 79 | 2 | 2 | 2 | 4 |
| flat-opt-v3 | 150 | 108 | 60 | 29 | 52 | 1 |
| spans-v5 | 150 | 117 | 54 | 28 | 51 | 0 |
| typed-v6 | 150 | 119 | 51 | 29 | 51 | 0 |

Fast path coverage=0.525;needsLLM=186/400 (not scored as a failure). Correctness among handled=0.9714285714285714.

Hybrid replay is analytical, not new inference or a measured end-to-end hybrid latency. No wrong fast-path result is rescued by replay.
