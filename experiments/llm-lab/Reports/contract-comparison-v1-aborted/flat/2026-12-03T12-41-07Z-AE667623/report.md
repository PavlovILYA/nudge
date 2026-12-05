# LLM Lab 2026-12-03T12-41-07Z-AE667623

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

Native measured attempts (including failures): 8/8. Runtime mean: 23945.3 ms; median: 25457.1 ms; p95 (nearest rank): 28501.3 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
attempt_id=0A3792A4-D858-481F-92E2-204572FE769F status=success started=2026-12-03T12:41:07Z finished=2026-12-03T12:41:27Z
json_attempt_id=0A3792A4-D858-481F-92E2-204572FE769F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=19907.3 ms
load=842.6 ms prefill=13754.8 ms
first_token=15135.4 ms generation=4773.8 ms total_runtime=19834.4 ms
json_decode=0.5 ms validation=32.9 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=820 output_tokens=22
resident_mb=759 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T12:41:07Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T12:41:08Z rss_mb=674 footprint_mb=104 available_mb=unavailable | after_context_ready@2026-12-03T12:41:08Z rss_mb=720 footprint_mb=149 available_mb=unavailable | before_prefill@2026-12-03T12:41:08Z rss_mb=721 footprint_mb=150 available_mb=unavailable | after_prefill@2026-12-03T12:41:22Z rss_mb=697 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T12:41:22Z rss_mb=697 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T12:41:27Z rss_mb=759 footprint_mb=205 available_mb=unavailable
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
attempt_id=030350EA-3F23-41B4-AD06-9E4C15308430 status=success started=2026-12-03T12:41:27Z finished=2026-12-03T12:41:55Z
json_attempt_id=030350EA-3F23-41B4-AD06-9E4C15308430 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=27926.2 ms
load=0.0 ms prefill=13301.9 ms
first_token=13488.3 ms generation=14454.2 ms total_runtime=27792.3 ms
json_decode=15.0 ms validation=84.7 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=828 output_tokens=46
resident_mb=758 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:41:27Z rss_mb=758 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T12:41:27Z rss_mb=758 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T12:41:27Z rss_mb=759 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T12:41:40Z rss_mb=720 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T12:41:40Z rss_mb=720 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T12:41:54Z rss_mb=640 footprint_mb=208 available_mb=unavailable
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
attempt_id=0B8FA8E0-75AF-4B0D-AA6B-2AD26B3DC50E status=success started=2026-12-03T12:41:55Z finished=2026-12-03T12:42:23Z
json_attempt_id=0B8FA8E0-75AF-4B0D-AA6B-2AD26B3DC50E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=28584.8 ms
load=0.0 ms prefill=14927.5 ms
first_token=15129.9 ms generation=13443.4 ms total_runtime=28501.3 ms
json_decode=0.8 ms validation=42.6 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=834 output_tokens=52
resident_mb=650 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:41:55Z rss_mb=640 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T12:41:55Z rss_mb=640 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T12:41:55Z rss_mb=654 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T12:42:10Z rss_mb=650 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T12:42:10Z rss_mb=650 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T12:42:23Z rss_mb=640 footprint_mb=211 available_mb=unavailable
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
attempt_id=7C7D989C-637D-473D-BAF0-17A9DAC5413B status=success started=2026-12-03T12:42:23Z finished=2026-12-03T12:42:50Z
json_attempt_id=7C7D989C-637D-473D-BAF0-17A9DAC5413B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=26808.9 ms
load=0.0 ms prefill=13531.5 ms
first_token=13675.6 ms generation=13140.9 ms total_runtime=26730.9 ms
json_decode=1.4 ms validation=24.9 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=833 output_tokens=60
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:42:23Z rss_mb=640 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T12:42:23Z rss_mb=640 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T12:42:23Z rss_mb=653 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T12:42:37Z rss_mb=655 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T12:42:37Z rss_mb=655 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T12:42:50Z rss_mb=688 footprint_mb=209 available_mb=unavailable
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
attempt_id=61E50D24-89D1-4A72-BCD8-F86A12BE3255 status=success started=2026-12-03T12:42:50Z finished=2026-12-03T12:43:16Z
json_attempt_id=61E50D24-89D1-4A72-BCD8-F86A12BE3255 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=25979.3 ms
load=0.0 ms prefill=13074.9 ms
first_token=13177.9 ms generation=12801.7 ms total_runtime=25921.5 ms
json_decode=3.0 ms validation=34.1 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=831 output_tokens=58
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:42:50Z rss_mb=686 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T12:42:50Z rss_mb=686 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T12:42:50Z rss_mb=686 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T12:43:03Z rss_mb=667 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T12:43:03Z rss_mb=667 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T12:43:16Z rss_mb=640 footprint_mb=212 available_mb=unavailable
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
attempt_id=511F0232-9F3F-488B-81E9-159737B05E2A status=success started=2026-12-03T12:43:16Z finished=2026-12-03T12:43:41Z
json_attempt_id=511F0232-9F3F-488B-81E9-159737B05E2A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=25074.3 ms
load=0.0 ms prefill=13474.5 ms
first_token=13621.2 ms generation=11448.4 ms total_runtime=24992.7 ms
json_decode=0.2 ms validation=33.7 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=830 output_tokens=53
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:43:16Z rss_mb=640 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T12:43:16Z rss_mb=640 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T12:43:16Z rss_mb=654 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T12:43:30Z rss_mb=658 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T12:43:30Z rss_mb=658 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T12:43:41Z rss_mb=686 footprint_mb=212 available_mb=unavailable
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
attempt_id=9D171475-F587-4B6F-B474-B4618BE6EF89 status=success started=2026-12-03T12:43:41Z finished=2026-12-03T12:44:00Z
json_attempt_id=9D171475-F587-4B6F-B474-B4618BE6EF89 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=18613.7 ms
load=0.0 ms prefill=13897.7 ms
first_token=13982.9 ms generation=4634.0 ms total_runtime=18546.4 ms
json_decode=0.2 ms validation=32.3 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=825 output_tokens=22
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:43:41Z rss_mb=685 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T12:43:41Z rss_mb=685 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T12:43:41Z rss_mb=685 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T12:43:55Z rss_mb=665 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T12:43:55Z rss_mb=665 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T12:44:00Z rss_mb=689 footprint_mb=210 available_mb=unavailable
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
attempt_id=A7EAD9D4-F948-4AB6-890B-196EE67BA572 status=success started=2026-12-03T12:44:00Z finished=2026-12-03T12:44:19Z
json_attempt_id=A7EAD9D4-F948-4AB6-890B-196EE67BA572 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=19256.6 ms
load=0.0 ms prefill=12602.0 ms
first_token=12690.6 ms generation=6625.0 ms total_runtime=19242.7 ms
json_decode=0.2 ms validation=9.6 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=825 output_tokens=29
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:44:00Z rss_mb=688 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T12:44:00Z rss_mb=688 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T12:44:00Z rss_mb=688 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T12:44:12Z rss_mb=661 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T12:44:12Z rss_mb=661 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T12:44:19Z rss_mb=690 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
