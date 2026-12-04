# LLM Lab 2026-12-03T23-16-23Z-2A915105

Contract: spans-v5. Fixed contexts; exact final draft comparison.

Correct: 2/2 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 2 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 2/2. Runtime mean: 8950.9 ms; median: 8950.9 ms; p95 (nearest rank): 11585.7 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
{
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D187034F-79F0-4245-9D23-EFCA5CD3A8F6 status=success started=2026-12-03T23:16:23Z finished=2026-12-03T23:16:29Z
json_attempt_id=D187034F-79F0-4245-9D23-EFCA5CD3A8F6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6399.9 ms
load=771.9 ms prefill=3940.6 ms
first_token=5296.5 ms generation=1081.2 ms total_runtime=6316.2 ms
json_decode=2.4 ms validation=27.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=6
resident_mb=794 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T23:16:23Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T23:16:24Z rss_mb=674 footprint_mb=102 available_mb=unavailable | after_context_ready@2026-12-03T23:16:24Z rss_mb=720 footprint_mb=147 available_mb=unavailable | before_prefill@2026-12-03T23:16:24Z rss_mb=720 footprint_mb=147 available_mb=unavailable | after_prefill@2026-12-03T23:16:28Z rss_mb=757 footprint_mb=185 available_mb=unavailable | generation_0@2026-12-03T23:16:28Z rss_mb=757 footprint_mb=185 available_mb=unavailable | after_generation@2026-12-03T23:16:29Z rss_mb=794 footprint_mb=190 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 15:20","preferenceText":"без будильника"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=416F7E05-DDD4-4F3D-BA9E-B1C97E9E8583 status=success started=2026-12-03T23:16:29Z finished=2026-12-03T23:16:41Z
json_attempt_id=416F7E05-DDD4-4F3D-BA9E-B1C97E9E8583 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=91 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=11705.1 ms
load=0.0 ms prefill=4562.5 ms
first_token=4681.4 ms generation=6989.9 ms total_runtime=11585.7 ms
json_decode=9.6 ms validation=95.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=259 output_tokens=28
resident_mb=794 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:16:29Z rss_mb=794 footprint_mb=191 available_mb=unavailable | after_context_ready@2026-12-03T23:16:29Z rss_mb=794 footprint_mb=191 available_mb=unavailable | before_prefill@2026-12-03T23:16:29Z rss_mb=794 footprint_mb=191 available_mb=unavailable | after_prefill@2026-12-03T23:16:34Z rss_mb=663 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T23:16:34Z rss_mb=663 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T23:16:41Z rss_mb=625 footprint_mb=196 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
