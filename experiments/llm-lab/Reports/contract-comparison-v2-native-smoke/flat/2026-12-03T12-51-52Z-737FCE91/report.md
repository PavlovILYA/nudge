# LLM Lab 2026-12-03T12-51-52Z-737FCE91

Contract: flat-0.6.0.6. Fixed contexts; exact final draft comparison.

Correct: 8/8 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 8 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 8/8. Runtime mean: 22187.4 ms; median: 23618.6 ms; p95 (nearest rank): 24889.8 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| preferences | 1 | 1 |
| relative | 1 | 1 |
| repeat | 1 | 1 |
| speech_spacing | 1 | 1 |
| undated | 1 | 1 |
| weekly | 2 | 2 |
| word_order | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| tomorrow_milk_late_clock | PASS |
| speech_spaced_noon | PASS |
| weekly_sunday_noon | PASS |
| weekly_multiple | PASS |
| tomorrow_alarm_off | PASS |
| relative_45 | PASS |
| every_five_minutes | PASS |

## undated_shop: PASS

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
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Сходить в магазин"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Сходить в магазин",
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=77C4E97B-0510-4C4E-B62F-517BA4CF1674 status=success started=2026-12-03T12:51:52Z finished=2026-12-03T12:52:11Z
json_attempt_id=77C4E97B-0510-4C4E-B62F-517BA4CF1674 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=19120.6 ms
load=833.2 ms prefill=12917.4 ms
first_token=14367.9 ms generation=4759.0 ms total_runtime=19050.6 ms
json_decode=0.6 ms validation=33.5 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=820 output_tokens=22
resident_mb=748 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T12:51:52Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T12:51:53Z rss_mb=676 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T12:51:53Z rss_mb=721 footprint_mb=142 available_mb=unavailable | before_prefill@2026-12-03T12:51:53Z rss_mb=722 footprint_mb=142 available_mb=unavailable | after_prefill@2026-12-03T12:52:06Z rss_mb=688 footprint_mb=187 available_mb=unavailable | generation_0@2026-12-03T12:52:06Z rss_mb=688 footprint_mb=187 available_mb=unavailable | after_generation@2026-12-03T12:52:11Z rss_mb=748 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: PASS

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
  "date" : "2026-12-02T07:00:00Z",
  "precision" : "time",
  "title" : "Купить молока"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Купить молока",
 "dayOffset": 1,
 "hour": 10,
 "minute": 0,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=02D0F18B-A896-4ACE-A9A1-362FE81B9982 status=success started=2026-12-03T12:52:11Z finished=2026-12-03T12:52:35Z
json_attempt_id=02D0F18B-A896-4ACE-A9A1-362FE81B9982 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=23813.6 ms
load=0.0 ms prefill=14331.8 ms
first_token=14431.9 ms generation=9399.6 ms total_runtime=23747.4 ms
json_decode=0.2 ms validation=32.4 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=828 output_tokens=46
resident_mb=749 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:52:11Z rss_mb=747 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T12:52:11Z rss_mb=747 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T12:52:11Z rss_mb=747 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T12:52:25Z rss_mb=709 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T12:52:25Z rss_mb=709 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T12:52:35Z rss_mb=749 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: PASS

Input: Напомни завтра в 12: 0 0 позвонить Кире

Normalized: Напомни завтра в 12:00 позвонить Кире

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T09:00:00Z",
    "precision" : "time",
    "title" : "Позвонить Кире"
  },
  "normalizedText" : "Напомни завтра в 12:00 позвонить Кире",
  "outcome" : "draft",
  "requiredNormalizations" : [
    "transcript_clock_spacing_normalized"
  ]
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T09:00:00Z",
  "precision" : "time",
  "title" : "Позвонить Кире"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Позвонить Кире",
 "dayOffset": 1,
 "hour": 12,
 "minute": 0,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=17D74680-B86B-408A-8F56-2802D1D41DF3 status=success started=2026-12-03T12:52:35Z finished=2026-12-03T12:52:59Z
json_attempt_id=17D74680-B86B-408A-8F56-2802D1D41DF3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=24351.8 ms
load=0.0 ms prefill=13089.2 ms
first_token=13183.6 ms generation=11177.0 ms total_runtime=24286.5 ms
json_decode=0.2 ms validation=33.2 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=834 output_tokens=52
resident_mb=750 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:52:35Z rss_mb=748 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T12:52:35Z rss_mb=748 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T12:52:35Z rss_mb=748 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T12:52:48Z rss_mb=721 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T12:52:48Z rss_mb=721 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T12:52:59Z rss_mb=750 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: PASS

Input: Каждое воскресенье в 12:00 позвонить маме

Normalized: Каждое воскресенье в 12:00 позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-06T09:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        1
      ]
    },
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Каждое воскресенье в 12:00 позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-06T09:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      1
    ]
  },
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Позвонить маме",
 "hour": 12,
 "minute": 0,
 "repeatUnit": "weekdays",
 "interval": 1,
 "weekdays": [1]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=82D26546-41A1-4790-8622-6BED4BC08EFB status=success started=2026-12-03T12:52:59Z finished=2026-12-03T12:53:23Z
json_attempt_id=82D26546-41A1-4790-8622-6BED4BC08EFB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=23535.6 ms
load=0.0 ms prefill=11565.2 ms
first_token=11652.9 ms generation=11896.9 ms total_runtime=23489.8 ms
json_decode=0.3 ms validation=25.0 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=833 output_tokens=60
resident_mb=749 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:52:59Z rss_mb=749 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T12:52:59Z rss_mb=749 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T12:52:59Z rss_mb=749 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T12:53:11Z rss_mb=722 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T12:53:11Z rss_mb=722 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T12:53:23Z rss_mb=678 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_multiple: PASS

Input: Каждый понедельник и пятницу в 09:00 заниматься спортом

Normalized: Каждый понедельник и пятницу в 09:00 заниматься спортом

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-04T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        2,
        6
      ]
    },
    "title" : "Заниматься спортом"
  },
  "normalizedText" : "Каждый понедельник и пятницу в 09:00 заниматься спортом",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-04T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      2,
      6
    ]
  },
  "title" : "Заниматься спортом"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Занять спорт",
 "hour": 9,
 "minute": 0,
 "repeatUnit": "weekdays",
 "interval": 1,
 "weekdays": [2,6]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=48BF3A44-3B41-44CE-AE6C-3791B162C61C status=success started=2026-12-03T12:53:23Z finished=2026-12-03T12:53:47Z
json_attempt_id=48BF3A44-3B41-44CE-AE6C-3791B162C61C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=23809.3 ms
load=0.0 ms prefill=13236.4 ms
first_token=13349.6 ms generation=10483.5 ms total_runtime=23766.3 ms
json_decode=0.2 ms validation=19.5 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=831 output_tokens=58
resident_mb=722 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:53:23Z rss_mb=677 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T12:53:23Z rss_mb=677 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T12:53:23Z rss_mb=691 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T12:53:36Z rss_mb=701 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T12:53:36Z rss_mb=701 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T12:53:47Z rss_mb=722 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_alarm_off: PASS

Input: Завтра в 10 утра купить хлеб без будильника

Normalized: Завтра в 10 утра купить хлеб без будильника

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T07:00:00Z",
    "precision" : "time",
    "title" : "Купить хлеб"
  },
  "normalizedText" : "Завтра в 10 утра купить хлеб без будильника",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T07:00:00Z",
  "precision" : "time",
  "title" : "Купить хлеб"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Купить хлеба",
 "dayOffset": 1,
 "hour": 10,
 "minute": 0,
 "alarm": false,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=393526E5-BB83-4A90-9AEB-EE7EF2B9EA3E status=success started=2026-12-03T12:53:47Z finished=2026-12-03T12:54:12Z
json_attempt_id=393526E5-BB83-4A90-9AEB-EE7EF2B9EA3E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=24956.9 ms
load=0.0 ms prefill=12861.6 ms
first_token=12952.0 ms generation=12014.7 ms total_runtime=24889.8 ms
json_decode=0.2 ms validation=35.1 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=830 output_tokens=53
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:53:47Z rss_mb=721 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T12:53:47Z rss_mb=721 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T12:53:47Z rss_mb=721 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T12:53:59Z rss_mb=694 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T12:53:59Z rss_mb=694 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T12:54:11Z rss_mb=719 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_45: PASS

Input: Через 45 минут проверить духовку

Normalized: Через 45 минут проверить духовку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T09:45:00Z",
    "precision" : "time",
    "title" : "Проверить духовку"
  },
  "normalizedText" : "Через 45 минут проверить духовку",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T09:45:00Z",
  "precision" : "time",
  "title" : "Проверить духовку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Проверить духовку",
 "relativeMinutes": 45
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=26CC5D29-2547-485F-8399-76726719B776 status=success started=2026-12-03T12:54:12Z finished=2026-12-03T12:54:31Z
json_attempt_id=26CC5D29-2547-485F-8399-76726719B776 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=19414.0 ms
load=0.0 ms prefill=14351.3 ms
first_token=14447.0 ms generation=4967.9 ms total_runtime=19350.2 ms
json_decode=0.4 ms validation=31.5 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=825 output_tokens=22
resident_mb=719 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:54:12Z rss_mb=719 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T12:54:12Z rss_mb=719 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T12:54:12Z rss_mb=719 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T12:54:26Z rss_mb=657 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T12:54:26Z rss_mb=657 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T12:54:31Z rss_mb=709 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_five_minutes: PASS

Input: Каждые 5 минут проверять прибор

Normalized: Каждые 5 минут проверять прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T09:05:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 5,
      "unit" : "minutes",
      "weekdays" : [

      ]
    },
    "title" : "Проверять прибор"
  },
  "normalizedText" : "Каждые 5 минут проверять прибор",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T09:05:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 5,
    "unit" : "minutes",
    "weekdays" : [

    ]
  },
  "title" : "Проверять прибор"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Проверять прибор",
 "repeatUnit": "minutes",
 "interval": 5
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2B9FC163-70A7-45E5-84F1-307F069FBEF7 status=success started=2026-12-03T12:54:31Z finished=2026-12-03T12:54:50Z
json_attempt_id=2B9FC163-70A7-45E5-84F1-307F069FBEF7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=18933.1 ms
load=0.0 ms prefill=12771.0 ms
first_token=12883.6 ms generation=6103.7 ms total_runtime=18918.7 ms
json_decode=0.2 ms validation=10.1 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=825 output_tokens=29
resident_mb=723 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:54:31Z rss_mb=708 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T12:54:31Z rss_mb=708 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T12:54:31Z rss_mb=721 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T12:54:44Z rss_mb=702 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T12:54:44Z rss_mb=702 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T12:54:50Z rss_mb=723 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
