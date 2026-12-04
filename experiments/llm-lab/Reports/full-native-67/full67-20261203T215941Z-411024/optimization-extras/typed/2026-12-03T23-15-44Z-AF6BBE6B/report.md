# LLM Lab 2026-12-03T23-15-44Z-AF6BBE6B

Contract: typed-v6. Fixed contexts; exact final draft comparison.

Correct: 2/2 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 2 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 2/2. Runtime mean: 13086.1 ms; median: 13086.1 ms; p95 (nearest rank): 13671.7 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
 "schedule": {
"type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=164DB533-1481-4C4A-ADFC-724801A89EFB status=success started=2026-12-03T23:15:44Z finished=2026-12-03T23:15:57Z
json_attempt_id=164DB533-1481-4C4A-ADFC-724801A89EFB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=12590.5 ms
load=1078.7 ms prefill=6284.3 ms
first_token=8914.9 ms generation=3650.2 ms total_runtime=12500.5 ms
json_decode=3.9 ms validation=43.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=18
resident_mb=736 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T23:15:45Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T23:15:47Z rss_mb=652 footprint_mb=103 available_mb=unavailable | after_context_ready@2026-12-03T23:15:47Z rss_mb=698 footprint_mb=149 available_mb=unavailable | before_prefill@2026-12-03T23:15:47Z rss_mb=698 footprint_mb=149 available_mb=unavailable | after_prefill@2026-12-03T23:15:53Z rss_mb=683 footprint_mb=189 available_mb=unavailable | generation_0@2026-12-03T23:15:53Z rss_mb=683 footprint_mb=189 available_mb=unavailable | after_generation@2026-12-03T23:15:57Z rss_mb=736 footprint_mb=196 available_mb=unavailable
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
{
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "15:20"
},"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E35AD639-A7E7-4E33-B549-ACE8F9D8A60A status=success started=2026-12-03T23:15:57Z finished=2026-12-03T23:16:11Z
json_attempt_id=E35AD639-A7E7-4E33-B549-ACE8F9D8A60A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=91 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13745.4 ms
load=0.0 ms prefill=6511.2 ms
first_token=6620.5 ms generation=7115.4 ms total_runtime=13671.7 ms
json_decode=1.3 ms validation=36.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=388 output_tokens=40
resident_mb=738 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:15:57Z rss_mb=738 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T23:15:57Z rss_mb=738 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T23:15:57Z rss_mb=739 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T23:16:04Z rss_mb=716 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T23:16:04Z rss_mb=716 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T23:16:11Z rss_mb=628 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
