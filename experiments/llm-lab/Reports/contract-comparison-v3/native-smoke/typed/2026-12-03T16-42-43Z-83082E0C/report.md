# LLM Lab 2026-12-03T16-42-43Z-83082E0C

Contract: typed-v3. Fixed contexts; exact final draft comparison.

Correct: 2/8 (25.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 2 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 6 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 8/8. Runtime mean: 21796.8 ms; median: 22559.4 ms; p95 (nearest rank): 28597.5 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| preferences | 1 | 1 |
| relative | 0 | 1 |
| repeat | 0 | 1 |
| speech_spacing | 0 | 1 |
| undated | 1 | 1 |
| weekly | 0 | 2 |
| word_order | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| tomorrow_milk_late_clock | WRONG_ACCEPTANCE |
| speech_spaced_noon | WRONG_ACCEPTANCE |
| weekly_sunday_noon | WRONG_ACCEPTANCE |
| weekly_multiple | WRONG_ACCEPTANCE |
| tomorrow_alarm_off | PASS |
| relative_45 | WRONG_ACCEPTANCE |
| every_five_minutes | WRONG_ACCEPTANCE |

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
 "schedule": {
 "type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5A90B0FE-07A4-4F58-A2BC-6F4121F3B708 status=success started=2026-12-03T16:42:43Z finished=2026-12-03T16:43:01Z
json_attempt_id=5A90B0FE-07A4-4F58-A2BC-6F4121F3B708 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17830.1 ms
load=831.0 ms prefill=10877.0 ms
first_token=12284.3 ms generation=5584.2 ms total_runtime=17785.8 ms
json_decode=2.3 ms validation=13.2 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=618 output_tokens=28
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T16:42:43Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T16:42:44Z rss_mb=675 footprint_mb=95 available_mb=unavailable | after_context_ready@2026-12-03T16:42:44Z rss_mb=721 footprint_mb=140 available_mb=unavailable | before_prefill@2026-12-03T16:42:44Z rss_mb=721 footprint_mb=141 available_mb=unavailable | after_prefill@2026-12-03T16:42:55Z rss_mb=633 footprint_mb=186 available_mb=unavailable | generation_0@2026-12-03T16:42:55Z rss_mb=633 footprint_mb=186 available_mb=unavailable | after_generation@2026-12-03T16:43:00Z rss_mb=704 footprint_mb=193 available_mb=unavailable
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
  "date" : "2026-12-02T07:00:00Z",
  "precision" : "time",
  "title" : "Напомни мне завтра купить молока в 10 утра"
}
```
Error: none

Differences: title: expected=Купить молока, actual=Напомни мне завтра купить молока в 10 утра

Original generation (before Swift normalization):
```json
{
 "title": "Напомни мне завтра купить молока в 10 утра",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=44894C94-A2EA-42E1-B1E5-FDCD150A05AC status=success started=2026-12-03T16:43:01Z finished=2026-12-03T16:43:24Z
json_attempt_id=44894C94-A2EA-42E1-B1E5-FDCD150A05AC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23008.6 ms
load=0.0 ms prefill=10109.9 ms
first_token=10250.5 ms generation=12820.0 ms total_runtime=22990.0 ms
json_decode=2.2 ms validation=7.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=57
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:43:01Z rss_mb=704 footprint_mb=192 available_mb=unavailable | after_context_ready@2026-12-03T16:43:01Z rss_mb=704 footprint_mb=192 available_mb=unavailable | before_prefill@2026-12-03T16:43:01Z rss_mb=717 footprint_mb=192 available_mb=unavailable | after_prefill@2026-12-03T16:43:11Z rss_mb=680 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T16:43:11Z rss_mb=680 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T16:43:24Z rss_mb=720 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: WRONG_ACCEPTANCE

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
  "title" : "Напомни завтра в 12:00 позвонить Кире"
}
```
Error: none

Differences: title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

Original generation (before Swift normalization):
```json
{
 "title": "Напомни завтра в 12:00 позвонить Кире",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "12:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5ABAA6CF-73F7-41F6-8EE9-78A5E6198114 status=success started=2026-12-03T16:43:24Z finished=2026-12-03T16:43:47Z
json_attempt_id=5ABAA6CF-73F7-41F6-8EE9-78A5E6198114 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23204.4 ms
load=0.0 ms prefill=10302.8 ms
first_token=10396.0 ms generation=12861.6 ms total_runtime=23186.6 ms
json_decode=0.4 ms validation=8.7 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=632 output_tokens=62
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:43:24Z rss_mb=718 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T16:43:24Z rss_mb=718 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T16:43:24Z rss_mb=718 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T16:43:34Z rss_mb=700 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T16:43:34Z rss_mb=700 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T16:43:47Z rss_mb=720 footprint_mb=196 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: WRONG_ACCEPTANCE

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
  "title" : "Каждое воскресенье в 12:00 позвонить маме"
}
```
Error: none

Differences: title: expected=Позвонить маме, actual=Каждое воскресенье в 12:00 позвонить маме

Original generation (before Swift normalization):
```json
{
 "title": "Каждое воскресенье в 12:00 позвонить маме",
 "schedule": {
 "type": "weekly",
 "days": ["sunday"],
 "time": "12:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=59F50E8F-2042-4E4C-82A3-29AE704BD83A status=success started=2026-12-03T16:43:47Z finished=2026-12-03T16:44:09Z
json_attempt_id=59F50E8F-2042-4E4C-82A3-29AE704BD83A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22449.8 ms
load=0.0 ms prefill=10059.7 ms
first_token=10171.2 ms generation=12308.1 ms total_runtime=22420.1 ms
json_decode=2.2 ms validation=13.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=631 output_tokens=61
resident_mb=719 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:43:47Z rss_mb=719 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T16:43:47Z rss_mb=719 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T16:43:47Z rss_mb=719 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T16:43:57Z rss_mb=699 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T16:43:57Z rss_mb=699 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T16:44:09Z rss_mb=707 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_multiple: WRONG_ACCEPTANCE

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
  "title" : "Каждый понедельник и пятницу в 09:00 заниматься спортом"
}
```
Error: none

Differences: title: expected=Заниматься спортом, actual=Каждый понедельник и пятницу в 09:00 заниматься спортом

Original generation (before Swift normalization):
```json
{
 "title": "Каждый понедельник и пятницу в 09:00 заниматься спортом",
 "schedule": {
 "type": "weekly",
 "days": [
 "monday",
 "friday"
 ],
 "time": "09:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0FD8E15B-F7B3-4C8A-BFFE-70E4C4570CD4 status=success started=2026-12-03T16:44:09Z finished=2026-12-03T16:44:38Z
json_attempt_id=0FD8E15B-F7B3-4C8A-BFFE-70E4C4570CD4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=28627.5 ms
load=0.0 ms prefill=11484.6 ms
first_token=11598.4 ms generation=17036.7 ms total_runtime=28597.5 ms
json_decode=1.8 ms validation=15.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=629 output_tokens=72
resident_mb=707 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:44:09Z rss_mb=706 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T16:44:09Z rss_mb=707 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T16:44:09Z rss_mb=719 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T16:44:21Z rss_mb=697 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T16:44:21Z rss_mb=697 footprint_mb=195 available_mb=unavailable | generation_64@2026-12-03T16:44:36Z rss_mb=683 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T16:44:38Z rss_mb=648 footprint_mb=200 available_mb=unavailable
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
 "title": "Купить хлеб",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
},
"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=04C79D0A-407A-4D9D-8360-08C4924B7F44 status=success started=2026-12-03T16:44:38Z finished=2026-12-03T16:45:01Z
json_attempt_id=04C79D0A-407A-4D9D-8360-08C4924B7F44 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22722.7 ms
load=0.0 ms prefill=11402.5 ms
first_token=11550.2 ms generation=11238.7 ms total_runtime=22698.6 ms
json_decode=1.0 ms validation=7.6 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=628 output_tokens=51
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:44:38Z rss_mb=643 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T16:44:38Z rss_mb=643 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T16:44:38Z rss_mb=652 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T16:44:49Z rss_mb=670 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T16:44:49Z rss_mb=670 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T16:45:01Z rss_mb=690 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_45: WRONG_ACCEPTANCE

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
  "title" : "Через 45 минут проверить духовку"
}
```
Error: none

Differences: title: expected=Проверить духовку, actual=Через 45 минут проверить духовку

Original generation (before Swift normalization):
```json
{
 "title": "Через 45 минут проверить духовку",
 "schedule": {
 "type": "after",
 "minutes": 45
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2C1FB496-D01F-4C68-A082-6D4D8258B24F status=success started=2026-12-03T16:45:01Z finished=2026-12-03T16:45:19Z
json_attempt_id=2C1FB496-D01F-4C68-A082-6D4D8258B24F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18787.2 ms
load=0.0 ms prefill=10305.5 ms
first_token=10386.7 ms generation=8442.5 ms total_runtime=18761.6 ms
json_decode=1.8 ms validation=8.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=41
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:45:01Z rss_mb=689 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T16:45:01Z rss_mb=689 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T16:45:01Z rss_mb=689 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T16:45:11Z rss_mb=671 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T16:45:11Z rss_mb=671 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T16:45:19Z rss_mb=693 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_five_minutes: WRONG_ACCEPTANCE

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
  "title" : "Проверить прибор"
}
```
Error: none

Differences: title: expected=Проверять прибор, actual=Проверить прибор

Original generation (before Swift normalization):
```json
{
 "title": "Проверить прибор",
 "schedule": {
 "type": "interval",
 "unit": "minutes",
 "every": 5
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7C6708A7-8B61-4C68-A41A-EA71B5D12D6A status=success started=2026-12-03T16:45:19Z finished=2026-12-03T16:45:37Z
json_attempt_id=7C6708A7-8B61-4C68-A41A-EA71B5D12D6A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17961.4 ms
load=0.0 ms prefill=9498.7 ms
first_token=9643.7 ms generation=8424.1 ms total_runtime=17934.6 ms
json_decode=3.4 ms validation=8.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=43
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:45:19Z rss_mb=692 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T16:45:19Z rss_mb=692 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T16:45:19Z rss_mb=692 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T16:45:29Z rss_mb=672 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T16:45:29Z rss_mb=672 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T16:45:37Z rss_mb=693 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
