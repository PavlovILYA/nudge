# LLM Lab 2026-12-03T23-15-19Z-CD96E459

Contract: flat-opt-v3. Fixed contexts; exact final draft comparison.

Correct: 2/2 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 2 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 2/2. Runtime mean: 9094.7 ms; median: 9094.7 ms; p95 (nearest rank): 11446.0 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| action_preservation | 2 | 2 |

## Cases

| Case | Classification |
|---|---|
| literal_company_letter | PASS |
| dated_company_letter | PASS |

## literal_company_letter: PASS

Input: Позвонить в компанию А

Normalized: Позвонить в компанию А

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Позвонить в компанию А"
  },
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Позвонить в компанию А"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить в компанию А"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F13A6209-71F5-41AA-9F65-615A9E424E35 status=success started=2026-12-03T23:15:20Z finished=2026-12-03T23:15:27Z
json_attempt_id=F13A6209-71F5-41AA-9F65-615A9E424E35 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=7026.3 ms
load=652.9 ms prefill=3469.4 ms
first_token=4650.0 ms generation=2160.9 ms total_runtime=6743.5 ms
json_decode=1.8 ms validation=82.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=12
resident_mb=794 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T23:15:20Z rss_mb=13 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T23:15:21Z rss_mb=676 footprint_mb=94 available_mb=unavailable | after_context_ready@2026-12-03T23:15:21Z rss_mb=722 footprint_mb=139 available_mb=unavailable | before_prefill@2026-12-03T23:15:21Z rss_mb=722 footprint_mb=139 available_mb=unavailable | after_prefill@2026-12-03T23:15:24Z rss_mb=758 footprint_mb=176 available_mb=unavailable | generation_0@2026-12-03T23:15:24Z rss_mb=758 footprint_mb=176 available_mb=unavailable | after_generation@2026-12-03T23:15:27Z rss_mb=794 footprint_mb=182 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## dated_company_letter: PASS

Input: Завтра в 15:20 позвонить в компанию А без будильника

Normalized: Завтра в 15:20 позвонить в компанию А без будильника

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T12:20:00Z",
    "precision" : "time",
    "title" : "Позвонить в компанию А"
  },
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T12:20:00Z",
  "precision" : "time",
  "title" : "Позвонить в компанию А"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить в компанию А","dayOffset":1,"hour":15,"minute":20,"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1767D2F2-4EF8-4B72-A2BE-1CDABFE4D674 status=success started=2026-12-03T23:15:27Z finished=2026-12-03T23:15:38Z
json_attempt_id=1767D2F2-4EF8-4B72-A2BE-1CDABFE4D674 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=91 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11563.2 ms
load=0.0 ms prefill=4214.3 ms
first_token=4293.0 ms generation=7223.0 ms total_runtime=11446.0 ms
json_decode=0.4 ms validation=75.2 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=206 output_tokens=34
resident_mb=796 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:15:27Z rss_mb=796 footprint_mb=182 available_mb=unavailable | after_context_ready@2026-12-03T23:15:27Z rss_mb=796 footprint_mb=182 available_mb=unavailable | before_prefill@2026-12-03T23:15:27Z rss_mb=796 footprint_mb=182 available_mb=unavailable | after_prefill@2026-12-03T23:15:31Z rss_mb=728 footprint_mb=184 available_mb=unavailable | generation_0@2026-12-03T23:15:31Z rss_mb=728 footprint_mb=184 available_mb=unavailable | after_generation@2026-12-03T23:15:38Z rss_mb=722 footprint_mb=190 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
