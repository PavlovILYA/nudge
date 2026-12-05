# LLM Lab 2026-12-05T21-06-11Z-5201858C

Contract: flat-semantic-v1. Fixed contexts; exact final draft comparison.

Correct: 0/2 (0.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 0 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 2 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 2/2. Runtime mean: 48434.4 ms; median: 48434.4 ms; p95 (nearest rank): 56412.0 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| undated | 0 | 1 |
| word_order | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | WRONG_ACCEPTANCE |
| tomorrow_milk_late_clock | WRONG_ACCEPTANCE |

## undated_shop: WRONG_ACCEPTANCE

Input: Сходить в магазин

Normalized: Сходить в магазин

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Сходить в магазин"
  },
  "normalizedText" : "Сходить в магазин",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T21:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "days",
    "weekdays" : [

    ]
  },
  "title" : "Сходить в магазин"
}
```
Error: none

Differences: date: expected=nil, actual=Optional(2026-12-01 21:00:00 +0000); precision: expected=none, actual=time; alarm: expected=false, actual=true; calendar: expected=false, actual=true; recurrence: expected=nil, actual=Optional(LLMLab.ExpectedRule(unit: "days", interval: 1, weekdays: [], monthDay: nil))

Original generation (before Swift normalization):
```json
{
 "title":"Сходить в магазин",
 "hour":0,
 "minute":0,
 "repeatUnit":"days",
 "interval":1,
 "calendar":true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=67054276-E306-4CDB-AD9E-81652CCE8248 status=success started=2026-12-05T21:06:12Z finished=2026-12-05T21:07:08Z
json_attempt_id=67054276-E306-4CDB-AD9E-81652CCE8248 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-semantic-v1 grammar_profile=flat-semantic-v1 sampler=greedy
request_total=56472.8 ms
load=2493.1 ms prefill=31233.9 ms
first_token=34538.2 ms generation=22040.4 ms total_runtime=56412.0 ms
json_decode=7.0 ms validation=3.4 ms
system_tokens=656 fixed_prompt_tokens=742 text_budget_tokens=794 input_limit=1536
input_tokens=747 output_tokens=47
resident_mb=1444 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-05T21:06:12Z rss_mb=10 footprint_mb=6 available_mb=unavailable | after_weights_load@2026-12-05T21:06:15Z rss_mb=1399 footprint_mb=95 available_mb=unavailable | after_context_ready@2026-12-05T21:06:15Z rss_mb=1444 footprint_mb=141 available_mb=unavailable | before_prefill@2026-12-05T21:06:15Z rss_mb=1445 footprint_mb=141 available_mb=unavailable | after_prefill@2026-12-05T21:06:46Z rss_mb=1401 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-05T21:06:46Z rss_mb=1401 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-05T21:07:08Z rss_mb=1424 footprint_mb=223 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: WRONG_ACCEPTANCE

Input: Напомни мне завтра купить молока в 10 утра

Normalized: Напомни мне завтра купить молока в 10 утра

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T07:00:00Z",
    "precision" : "time",
    "title" : "Купить молока"
  },
  "normalizedText" : "Напомни мне завтра купить молока в 10 утра",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T09:10:00Z",
  "precision" : "time",
  "title" : "Купить молока"
}
```
Error: none

Differences: date: expected=Optional(2026-12-02 07:00:00 +0000), actual=Optional(2026-12-01 09:10:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title":"Купить молока","relativeMinutes":10,"calendar":true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BC90EEC7-3C2D-4D99-AD6B-7B0FFF3439ED status=success started=2026-12-05T21:07:08Z finished=2026-12-05T21:07:48Z
json_attempt_id=BC90EEC7-3C2D-4D99-AD6B-7B0FFF3439ED json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-semantic-v1 grammar_profile=flat-semantic-v1 sampler=greedy
request_total=40466.6 ms
load=0.0 ms prefill=32315.3 ms
first_token=32610.6 ms generation=8016.6 ms total_runtime=40456.9 ms
json_decode=3.0 ms validation=1.1 ms
system_tokens=656 fixed_prompt_tokens=742 text_budget_tokens=794 input_limit=1536
input_tokens=755 output_tokens=19
resident_mb=1432 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-05T21:07:08Z rss_mb=1425 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-05T21:07:08Z rss_mb=1425 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-05T21:07:08Z rss_mb=1440 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-05T21:07:40Z rss_mb=1264 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-05T21:07:40Z rss_mb=1264 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-05T21:07:48Z rss_mb=1432 footprint_mb=222 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
