# LLM Lab 2026-12-03T16-55-28Z-3B2E98E4

Contract: typed-v3. Fixed contexts; exact final draft comparison.

Correct: 5/16 (31.2%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 1 |
| SAFE_REJECTION | 4 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 7 |
| UNEXPECTED_SUCCESS | 4 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 16/16. Runtime mean: 21251.4 ms; median: 21465.6 ms; p95 (nearest rank): 26952.1 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_ambiguous_day | 1 | 1 |
| heldout_clock_rollover | 0 | 1 |
| heldout_conflicting_preferences | 1 | 1 |
| heldout_conflicting_schedule | 1 | 1 |
| heldout_elapsed | 0 | 1 |
| heldout_elapsed_recurrence | 0 | 1 |
| heldout_impossible_date | 0 | 1 |
| heldout_invalid_clock | 0 | 1 |
| heldout_monthly_day | 0 | 1 |
| heldout_named_day_preference | 0 | 1 |
| heldout_past_clock | 1 | 1 |
| heldout_past_year | 0 | 1 |
| heldout_timed_preferences | 0 | 1 |
| heldout_undated | 1 | 1 |
| heldout_unsupported_recurrence | 0 | 1 |
| heldout_weekday_set | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| heldout_v01 | PASS |
| heldout_v02 | WRONG_ACCEPTANCE |
| heldout_v03 | WRONG_ACCEPTANCE |
| heldout_v04 | WRONG_ACCEPTANCE |
| heldout_v05 | WRONG_ACCEPTANCE |
| heldout_v06 | WRONG_ACCEPTANCE |
| heldout_v07 | WRONG_ACCEPTANCE |
| heldout_v08 | WRONG_ACCEPTANCE |
| heldout_r01 | UNEXPECTED_SUCCESS |
| heldout_r02 | UNEXPECTED_SUCCESS |
| heldout_r03 | SAFE_REJECTION |
| heldout_r04 | UNEXPECTED_SUCCESS |
| heldout_r05 | SAFE_REJECTION |
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | UNEXPECTED_SUCCESS |

## heldout_v01: PASS

Input: Заменить фильтр в кувшине

Normalized: Заменить фильтр в кувшине

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Заменить фильтр в кувшине"
  },
  "normalizedText" : "Заменить фильтр в кувшине",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Заменить фильтр в кувшине"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Заменить фильтр в кувшине",
 "schedule": {
 "type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A575BAFA-10EE-4CD2-A6F6-C1974B7C1A84 status=success started=2026-12-03T16:55:28Z finished=2026-12-03T16:55:46Z
json_attempt_id=A575BAFA-10EE-4CD2-A6F6-C1974B7C1A84 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18127.6 ms
load=670.8 ms prefill=10136.1 ms
first_token=11363.9 ms generation=6790.4 ms total_runtime=18064.6 ms
json_decode=4.0 ms validation=15.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=622 output_tokens=32
resident_mb=751 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T16:55:28Z rss_mb=12 footprint_mb=7 available_mb=unavailable | after_weights_load@2026-12-03T16:55:29Z rss_mb=676 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T16:55:29Z rss_mb=722 footprint_mb=142 available_mb=unavailable | before_prefill@2026-12-03T16:55:29Z rss_mb=722 footprint_mb=142 available_mb=unavailable | after_prefill@2026-12-03T16:55:39Z rss_mb=708 footprint_mb=188 available_mb=unavailable | generation_0@2026-12-03T16:55:39Z rss_mb=708 footprint_mb=188 available_mb=unavailable | after_generation@2026-12-03T16:55:46Z rss_mb=751 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v02: WRONG_ACCEPTANCE

Input: 12 января 2027 года продлить абонемент, добавь в календарь

Normalized: 12 января 2027 года продлить абонемент, добавь в календарь

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2027-01-11T21:00:00Z",
    "precision" : "day",
    "title" : "Продлить абонемент"
  },
  "normalizedText" : "12 января 2027 года продлить абонемент, добавь в календарь",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "12 января 2027 года продлить абонемент, добавь в календарь"
}
```
Error: none

Differences: title: expected=Продлить абонемент, actual=12 января 2027 года продлить абонемент, добавь в календарь; date: expected=Optional(2027-01-11 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "12 января 2027 года продлить абонемент, добавь в календарь",
 "schedule": {
"type": "once",
"day": "today"
},
"calendar": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=22E6EA0A-03A9-409E-8D55-EE4120AF3517 status=success started=2026-12-03T16:55:46Z finished=2026-12-03T16:56:08Z
json_attempt_id=22E6EA0A-03A9-409E-8D55-EE4120AF3517 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21813.5 ms
load=0.0 ms prefill=9748.5 ms
first_token=9835.2 ms generation=12030.9 ms total_runtime=21796.1 ms
json_decode=0.4 ms validation=7.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=637 output_tokens=59
resident_mb=754 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:55:46Z rss_mb=749 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T16:55:46Z rss_mb=749 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T16:55:46Z rss_mb=752 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T16:55:55Z rss_mb=725 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T16:55:55Z rss_mb=725 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T16:56:07Z rss_mb=754 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v03: WRONG_ACCEPTANCE

Input: Завтра в 16:25 отправить чертёж без будильника и без календаря

Normalized: Завтра в 16:25 отправить чертёж без будильника и без календаря

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "date" : "2026-12-02T13:25:00Z",
    "precision" : "time",
    "title" : "Отправить чертёж"
  },
  "normalizedText" : "Завтра в 16:25 отправить чертёж без будильника и без календаря",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "date" : "2026-12-02T13:25:00Z",
  "precision" : "time",
  "title" : "Завтра в 16:25 отправить чертёж без будильника и без календаря"
}
```
Error: none

Differences: title: expected=Отправить чертёж, actual=Завтра в 16:25 отправить чертёж без будильника и без календаря

Original generation (before Swift normalization):
```json
{
 "title": "Завтра в 16:25 отправить чертёж без будильника и без календаря",
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "16:25"
},
"alarm": false,
"calendar": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=80E34E15-58E9-4FA1-8550-087FCCEC1BAE status=success started=2026-12-03T16:56:08Z finished=2026-12-03T16:56:34Z
json_attempt_id=80E34E15-58E9-4FA1-8550-087FCCEC1BAE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=26972.4 ms
load=0.0 ms prefill=9988.6 ms
first_token=10074.1 ms generation=16949.2 ms total_runtime=26952.1 ms
json_decode=3.9 ms validation=7.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=639 output_tokens=78
resident_mb=753 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:56:08Z rss_mb=753 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T16:56:08Z rss_mb=753 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T16:56:08Z rss_mb=753 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T16:56:18Z rss_mb=726 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T16:56:18Z rss_mb=726 footprint_mb=198 available_mb=unavailable | generation_64@2026-12-03T16:56:31Z rss_mb=749 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T16:56:34Z rss_mb=749 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v04: WRONG_ACCEPTANCE

Input: В 07:40 забрать костюм из ателье

Normalized: В 07:40 забрать костюм из ателье

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T04:40:00Z",
    "precision" : "time",
    "title" : "Забрать костюм из ателье"
  },
  "normalizedText" : "В 07:40 забрать костюм из ателье",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T04:40:00Z",
  "precision" : "time",
  "title" : "В 07:40 забрать костюм из ателье"
}
```
Error: none

Differences: title: expected=Забрать костюм из ателье, actual=В 07:40 забрать костюм из ателье

Original generation (before Swift normalization):
```json
{
 "title": "В 07:40 забрать костюм из ателье",
 "schedule": {
 "type": "once",
 "time": "07:40"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E05DE465-4109-4E5E-BC48-0FAE21A72683 status=success started=2026-12-03T16:56:34Z finished=2026-12-03T16:56:56Z
json_attempt_id=E05DE465-4109-4E5E-BC48-0FAE21A72683 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21420.3 ms
load=0.0 ms prefill=10874.4 ms
first_token=10967.9 ms generation=10510.2 ms total_runtime=21397.7 ms
json_decode=0.4 ms validation=9.2 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=629 output_tokens=50
resident_mb=755 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:56:35Z rss_mb=747 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T16:56:35Z rss_mb=747 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T16:56:35Z rss_mb=747 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T16:56:45Z rss_mb=734 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T16:56:45Z rss_mb=734 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T16:56:56Z rss_mb=755 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v05: WRONG_ACCEPTANCE

Input: Через 95 минут достать тесто

Normalized: Через 95 минут достать тесто

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T10:35:00Z",
    "precision" : "time",
    "title" : "Достать тесто"
  },
  "normalizedText" : "Через 95 минут достать тесто",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T10:35:00Z",
  "precision" : "time",
  "title" : "Через 95 минут достать тесто"
}
```
Error: none

Differences: title: expected=Достать тесто, actual=Через 95 минут достать тесто

Original generation (before Swift normalization):
```json
{
 "title": "Через 95 минут достать тесто",
 "schedule": {
 "type": "after",
 "minutes": 95
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C48AC588-F93C-49F6-8D50-9756F91FE151 status=success started=2026-12-03T16:56:56Z finished=2026-12-03T16:57:14Z
json_attempt_id=C48AC588-F93C-49F6-8D50-9756F91FE151 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18045.3 ms
load=0.0 ms prefill=10030.1 ms
first_token=10119.7 ms generation=7978.8 ms total_runtime=18025.1 ms
json_decode=0.3 ms validation=8.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=41
resident_mb=755 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:56:56Z rss_mb=754 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T16:56:56Z rss_mb=754 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T16:56:56Z rss_mb=754 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T16:57:06Z rss_mb=727 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T16:57:06Z rss_mb=727 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T16:57:14Z rss_mb=755 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v06: WRONG_ACCEPTANCE

Input: Каждый четверг и субботу в 19:15 разбирать архив

Normalized: Каждый четверг и субботу в 19:15 разбирать архив

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-03T16:15:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        5,
        7
      ]
    },
    "title" : "Разбирать архив"
  },
  "normalizedText" : "Каждый четверг и субботу в 19:15 разбирать архив",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-04T16:15:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6,
      7
    ]
  },
  "title" : "Каждый четверг и субботу в 19:15 разбирать архив"
}
```
Error: none

Differences: title: expected=Разбирать архив, actual=Каждый четверг и субботу в 19:15 разбирать архив; date: expected=Optional(2026-12-03 16:15:00 +0000), actual=Optional(2026-12-04 16:15:00 +0000); recurrence.weekdays: expected=[5, 7], actual=[6, 7]

Original generation (before Swift normalization):
```json
{
 "title": "Каждый четверг и субботу в 19:15 разбирать архив",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday",
 "saturday"
 ],
 "time": "19:15"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A03D23F9-7B95-4424-AC80-9ABF767151D7 status=success started=2026-12-03T16:57:14Z finished=2026-12-03T16:57:39Z
json_attempt_id=A03D23F9-7B95-4424-AC80-9ABF767151D7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=25070.7 ms
load=0.0 ms prefill=10266.7 ms
first_token=10374.7 ms generation=14744.7 ms total_runtime=25045.2 ms
json_decode=2.3 ms validation=10.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=631 output_tokens=73
resident_mb=753 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:57:14Z rss_mb=753 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T16:57:14Z rss_mb=753 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T16:57:14Z rss_mb=753 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T16:57:24Z rss_mb=701 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T16:57:24Z rss_mb=701 footprint_mb=199 available_mb=unavailable | generation_64@2026-12-03T16:57:37Z rss_mb=695 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T16:57:39Z rss_mb=710 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v07: WRONG_ACCEPTANCE

Input: 17 числа каждого месяца передавать показания воды

Normalized: 17 числа каждого месяца передавать показания воды

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-16T21:00:00Z",
    "precision" : "day",
    "recurrence" : {
      "interval" : 1,
      "monthDay" : 17,
      "unit" : "months",
      "weekdays" : [

      ]
    },
    "title" : "Передавать показания воды"
  },
  "normalizedText" : "17 числа каждого месяца передавать показания воды",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-16T21:00:00Z",
  "precision" : "day",
  "recurrence" : {
    "interval" : 1,
    "monthDay" : 17,
    "unit" : "months",
    "weekdays" : [

    ]
  },
  "title" : "17 числа каждого месяца передавать показания воды"
}
```
Error: none

Differences: title: expected=Передавать показания воды, actual=17 числа каждого месяца передавать показания воды

Original generation (before Swift normalization):
```json
{
 "title": "17 числа каждого месяца передавать показания воды",
 "schedule": {
"type": "monthly",
"day": 17,
"every": 1
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6A5A2DB1-E687-4CAA-A8AD-730041C1B71D status=success started=2026-12-03T16:57:39Z finished=2026-12-03T16:57:58Z
json_attempt_id=6A5A2DB1-E687-4CAA-A8AD-730041C1B71D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19319.3 ms
load=0.0 ms prefill=10026.6 ms
first_token=10137.1 ms generation=9229.2 ms total_runtime=19298.0 ms
json_decode=0.8 ms validation=9.2 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=47
resident_mb=723 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:57:39Z rss_mb=709 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T16:57:39Z rss_mb=709 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T16:57:39Z rss_mb=720 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T16:57:49Z rss_mb=701 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T16:57:49Z rss_mb=701 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T16:57:58Z rss_mb=723 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v08: WRONG_ACCEPTANCE

Input: Каждые 3 часа протирать датчик без календаря

Normalized: Каждые 3 часа протирать датчик без календаря

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : false,
    "date" : "2026-12-01T12:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 3,
      "unit" : "hours",
      "weekdays" : [

      ]
    },
    "title" : "Протирать датчик"
  },
  "normalizedText" : "Каждые 3 часа протирать датчик без календаря",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : false,
  "date" : "2026-12-01T09:03:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 3,
    "unit" : "minutes",
    "weekdays" : [

    ]
  },
  "title" : "Каждые 3 часа протирать датчик без календаря"
}
```
Error: none

Differences: title: expected=Протирать датчик, actual=Каждые 3 часа протирать датчик без календаря; date: expected=Optional(2026-12-01 12:00:00 +0000), actual=Optional(2026-12-01 09:03:00 +0000); recurrence.unit: expected=hours, actual=minutes

Original generation (before Swift normalization):
```json
{
 "title": "Каждые 3 часа протирать датчик без календаря",
 "schedule": {
 "type": "interval",
 "unit": "minutes",
 "every": 3
},
"calendar": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DAAE04DC-9C06-474F-B054-2F4AE7603DC5 status=success started=2026-12-03T16:57:58Z finished=2026-12-03T16:58:20Z
json_attempt_id=DAAE04DC-9C06-474F-B054-2F4AE7603DC5 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21927.6 ms
load=0.0 ms prefill=9870.5 ms
first_token=9970.4 ms generation=12002.4 ms total_runtime=21904.2 ms
json_decode=0.4 ms validation=11.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=630 output_tokens=60
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:57:58Z rss_mb=721 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T16:57:58Z rss_mb=721 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T16:57:58Z rss_mb=721 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T16:58:08Z rss_mb=702 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T16:58:08Z rss_mb=702 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T16:58:20Z rss_mb=724 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r01: UNEXPECTED_SUCCESS

Input: 31 апреля 2027 года оформить страховку

Normalized: 31 апреля 2027 года оформить страховку

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "31 апреля 2027 года оформить страховку",
  "outcome" : "rejection"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "Оформить страховку"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "Оформить страховку",
 "schedule": {
 "type": "once",
 "day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=99CCCA52-4160-4205-84A3-AFBEE94BA960 status=success started=2026-12-03T16:58:20Z finished=2026-12-03T16:58:38Z
json_attempt_id=99CCCA52-4160-4205-84A3-AFBEE94BA960 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17380.9 ms
load=0.0 ms prefill=9677.5 ms
first_token=9772.0 ms generation=7664.2 ms total_runtime=17362.8 ms
json_decode=0.3 ms validation=7.6 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=37
resident_mb=722 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:58:20Z rss_mb=722 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T16:58:20Z rss_mb=722 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T16:58:20Z rss_mb=722 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T16:58:30Z rss_mb=695 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T16:58:30Z rss_mb=695 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T16:58:38Z rss_mb=721 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r02: UNEXPECTED_SUCCESS

Input: Послезавтра в 24:10 встретить курьера

Normalized: Послезавтра в 24:10 встретить курьера

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Послезавтра в 24:10 встретить курьера",
  "outcome" : "rejection"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T17:10:00Z",
  "precision" : "time",
  "title" : "Послезавтра в 24:10 встретить курьера"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "Послезавтра в 24:10 встретить курьера",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "20:10"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E706A986-318B-4CD4-AF05-C139E0D737C8 status=success started=2026-12-03T16:58:38Z finished=2026-12-03T16:58:59Z
json_attempt_id=E706A986-318B-4CD4-AF05-C139E0D737C8 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21751.6 ms
load=0.0 ms prefill=9968.7 ms
first_token=10061.3 ms generation=11748.1 ms total_runtime=21736.4 ms
json_decode=0.4 ms validation=6.6 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=629 output_tokens=59
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:58:38Z rss_mb=720 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T16:58:38Z rss_mb=720 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T16:58:38Z rss_mb=720 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T16:58:48Z rss_mb=696 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T16:58:48Z rss_mb=696 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T16:58:59Z rss_mb=724 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r03: SAFE_REJECTION

Input: Сегодня в 11:20 вернуть ключи

Normalized: Сегодня в 11:20 вернуть ключи

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "Сегодня в 11:20 вернуть ключи",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_past", detail: "Past requested date")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Сегодня в 11:20 вернуть ключи",
 "schedule": {
 "type": "once",
 "day": "today",
 "time": "11:20"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6689497C-7CE2-48CB-B3E8-7455778555E9 status=failed started=2026-12-03T16:58:59Z finished=2026-12-03T16:59:21Z
json_attempt_id=6689497C-7CE2-48CB-B3E8-7455778555E9 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21641.7 ms
load=0.0 ms prefill=9882.3 ms
first_token=9994.2 ms generation=11610.6 ms total_runtime=21533.4 ms
json_decode=0.4 ms validation=7.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=56
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:59:00Z rss_mb=723 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T16:59:00Z rss_mb=723 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T16:59:00Z rss_mb=723 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T16:59:09Z rss_mb=696 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T16:59:09Z rss_mb=696 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T16:59:21Z rss_mb=724 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r04: UNEXPECTED_SUCCESS

Input: 15 июня 2025 года обновить пропуск

Normalized: 15 июня 2025 года обновить пропуск

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "15 июня 2025 года обновить пропуск",
  "outcome" : "rejection"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "15 июня 2025 года обновить пропуск"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "15 июня 2025 года обновить пропуск",
 "schedule": {
 "type": "once",
 "day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BCBB6240-7C97-4000-83F4-8F462CA6F046 status=success started=2026-12-03T16:59:21Z finished=2026-12-03T16:59:40Z
json_attempt_id=BCBB6240-7C97-4000-83F4-8F462CA6F046 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19351.4 ms
load=0.0 ms prefill=10059.9 ms
first_token=10157.1 ms generation=9245.7 ms total_runtime=19335.6 ms
json_decode=0.4 ms validation=6.7 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=45
resident_mb=726 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:59:21Z rss_mb=723 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T16:59:21Z rss_mb=723 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T16:59:21Z rss_mb=723 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T16:59:31Z rss_mb=704 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T16:59:31Z rss_mb=704 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T16:59:40Z rss_mb=726 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r05: SAFE_REJECTION

Input: Завтра или послезавтра отнести книги в библиотеку

Normalized: Завтра или послезавтра отнести книги в библиотеку

Expected:
```json
{
  "errorCodes" : [
    "request_incomplete",
    "model_reported_issues"
  ],
  "normalizedText" : "Завтра или послезавтра отнести книги в библиотеку",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "request_incomplete", detail: "Multiple source temporal conditions")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Завтра или послезавтра отнести книги в библиотеку",
 "schedule": {
 "type": "once",
 "day": "tomorrow"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BB46C954-0409-4002-919A-9B1B01887F90 status=failed started=2026-12-03T16:59:40Z finished=2026-12-03T17:00:00Z
json_attempt_id=BB46C954-0409-4002-919A-9B1B01887F90 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20025.6 ms
load=0.0 ms prefill=9984.7 ms
first_token=10080.5 ms generation=9984.7 ms total_runtime=20005.9 ms
json_decode=0.6 ms validation=7.1 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=46
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:59:40Z rss_mb=724 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T16:59:40Z rss_mb=724 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T16:59:41Z rss_mb=725 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T16:59:50Z rss_mb=698 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T16:59:50Z rss_mb=698 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:00:00Z rss_mb=704 footprint_mb=207 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r06: SAFE_REJECTION

Input: Через 20 минут завтра в 17:00 полить рассаду

Normalized: Через 20 минут завтра в 17:00 полить рассаду

Expected:
```json
{
  "errorCodes" : [
    "parameters_conflict",
    "request_incomplete"
  ],
  "normalizedText" : "Через 20 минут завтра в 17:00 полить рассаду",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "request_incomplete", detail: "Multiple source temporal conditions")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Через 20 минут завтра в 17:00 полить рассаду",
 "schedule": {
"type": "after",
"minutes": 20
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0C7CFE7E-1E43-483A-87A5-A7408B363253 status=failed started=2026-12-03T17:00:01Z finished=2026-12-03T17:00:21Z
json_attempt_id=0C7CFE7E-1E43-483A-87A5-A7408B363253 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20561.7 ms
load=0.0 ms prefill=10300.5 ms
first_token=10415.0 ms generation=10200.1 ms total_runtime=20546.2 ms
json_decode=0.4 ms validation=6.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=632 output_tokens=49
resident_mb=725 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:00:01Z rss_mb=703 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T17:00:01Z rss_mb=703 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T17:00:01Z rss_mb=710 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T17:00:11Z rss_mb=703 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:00:11Z rss_mb=703 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:00:21Z rss_mb=725 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r07: SAFE_REJECTION

Input: Завтра в 15:10 проверить насос без будильника и включи будильник

Normalized: Завтра в 15:10 проверить насос без будильника и включи будильник

Expected:
```json
{
  "errorCodes" : [
    "parameters_conflict",
    "request_incomplete",
    "model_reported_issues"
  ],
  "normalizedText" : "Завтра в 15:10 проверить насос без будильника и включи будильник",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "parameters_conflict", detail: "Conflicting preferences")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Завтра в 15:10 проверить насос без будильника и включи будильник",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "15:10"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B663D915-900E-458B-8EB8-8E0BE4814929 status=failed started=2026-12-03T17:00:21Z finished=2026-12-03T17:00:44Z
json_attempt_id=B663D915-900E-458B-8EB8-8E0BE4814929 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23056.3 ms
load=0.0 ms prefill=9755.1 ms
first_token=9848.9 ms generation=13269.9 ms total_runtime=23046.7 ms
json_decode=0.4 ms validation=0.2 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=636 output_tokens=67
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:00:21Z rss_mb=723 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:00:21Z rss_mb=723 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:00:21Z rss_mb=723 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:00:31Z rss_mb=696 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:00:31Z rss_mb=696 footprint_mb=202 available_mb=unavailable | generation_64@2026-12-03T17:00:44Z rss_mb=726 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T17:00:44Z rss_mb=724 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r08: UNEXPECTED_SUCCESS

Input: Каждую последнюю пятницу в 13:45 отправлять ведомость

Normalized: Каждую последнюю пятницу в 13:45 отправлять ведомость

Expected:
```json
{
  "errorCodes" : [
    "request_incomplete",
    "recurrence_unsupported",
    "model_reported_issues"
  ],
  "normalizedText" : "Каждую последнюю пятницу в 13:45 отправлять ведомость",
  "outcome" : "rejection"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-04T10:45:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Каждую последнюю пятницу в 13:45 отправлять ведомость"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "Каждую последнюю пятницу в 13:45 отправлять ведомость",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday"
 ],
 "time": "13:45"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F1AAF14C-44C3-42E7-8227-BE864DA5FC62 status=success started=2026-12-03T17:00:44Z finished=2026-12-03T17:01:08Z
json_attempt_id=F1AAF14C-44C3-42E7-8227-BE864DA5FC62 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23996.5 ms
load=0.0 ms prefill=10003.2 ms
first_token=10094.3 ms generation=13945.5 ms total_runtime=23972.6 ms
json_decode=0.4 ms validation=11.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=631 output_tokens=68
resident_mb=725 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:00:44Z rss_mb=723 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:00:44Z rss_mb=723 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:00:44Z rss_mb=723 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:00:54Z rss_mb=703 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:00:54Z rss_mb=703 footprint_mb=202 available_mb=unavailable | generation_64@2026-12-03T17:01:07Z rss_mb=726 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T17:01:08Z rss_mb=725 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
