# LLM Lab 2026-12-03T17-39-41Z-391330B2

Contract: spans-v3. Fixed contexts; exact final draft comparison.

Correct: 16/16 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 8 |
| SAFE_REJECTION | 8 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 0/0. Runtime mean: unavailable; median: unavailable; p95 (nearest rank): unavailable. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_ambiguous_day | 1 | 1 |
| heldout_clock_rollover | 1 | 1 |
| heldout_conflicting_preferences | 1 | 1 |
| heldout_conflicting_schedule | 1 | 1 |
| heldout_elapsed | 1 | 1 |
| heldout_elapsed_recurrence | 1 | 1 |
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_named_day_preference | 1 | 1 |
| heldout_past_clock | 1 | 1 |
| heldout_past_year | 1 | 1 |
| heldout_timed_preferences | 1 | 1 |
| heldout_undated | 1 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| heldout_v01 | PASS |
| heldout_v02 | PASS |
| heldout_v03 | PASS |
| heldout_v04 | PASS |
| heldout_v05 | PASS |
| heldout_v06 | PASS |
| heldout_v07 | PASS |
| heldout_v08 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION |
| heldout_r03 | SAFE_REJECTION |
| heldout_r04 | SAFE_REJECTION |
| heldout_r05 | SAFE_REJECTION |
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |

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
{"actionText":"Заменить фильтр в кувшине"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=33D8E75A-10D7-48FD-A1CB-A67E28C295DA status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=33D8E75A-10D7-48FD-A1CB-A67E28C295DA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=44.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=15.8 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v02: PASS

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
  "date" : "2027-01-11T21:00:00Z",
  "precision" : "day",
  "title" : "Продлить абонемент"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"продлить абонемент","dateText":"12 января 2027 года","preferenceText":"добавь в календарь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FF207544-551D-475C-BD1A-595BF1890751 status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=FF207544-551D-475C-BD1A-595BF1890751 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=25.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=13.7 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v03: PASS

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
  "title" : "Отправить чертёж"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"отправить чертёж","dateText":"Завтра","timeText":"в 16:25","preferenceText":"без будильника и без календаря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=787FDDD3-8CD7-4AC7-9C15-4C389C6AD447 status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=787FDDD3-8CD7-4AC7-9C15-4C389C6AD447 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=32.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=17.7 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v04: PASS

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
  "title" : "Забрать костюм из ателье"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"забрать костюм из ателье","timeText":"В 07:40"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=09DFD924-326A-4F33-BB64-AB63E77AD4F9 status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=09DFD924-326A-4F33-BB64-AB63E77AD4F9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=29.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=17.5 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v05: PASS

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
  "title" : "Достать тесто"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"достать тесто","dateText":"Через 95 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CEDA6139-FA66-4F8A-A814-303F83D3A425 status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=CEDA6139-FA66-4F8A-A814-303F83D3A425 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=28.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.1 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v06: PASS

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
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"разбирать архив","timeText":"в 19:15","repeatText":"Каждый четверг и субботу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6371F950-B14B-4C4F-9590-E1AD618B88ED status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=6371F950-B14B-4C4F-9590-E1AD618B88ED json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=25.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.6 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v07: PASS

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
  "title" : "Передавать показания воды"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"передавать показания воды","repeatText":"17 числа каждого месяца"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7A9BEEF8-3B52-4CEA-A8EB-4823468765AE status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=7A9BEEF8-3B52-4CEA-A8EB-4823468765AE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=29.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=17.6 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v08: PASS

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
  "date" : "2026-12-01T12:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 3,
    "unit" : "hours",
    "weekdays" : [

    ]
  },
  "title" : "Протирать датчик"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"протирать датчик","repeatText":"Каждые 3 часа","preferenceText":"без календаря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A90774EC-C57E-4663-BDCF-F1F1C91120C3 status=success started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=A90774EC-C57E-4663-BDCF-F1F1C91120C3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=32.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=20.5 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r01: SAFE_REJECTION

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
null
```
Error: ContractError(code: "date_invalid", detail: "Impossible calendar date")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"оформить страховку","dateText":"31 апреля 2027 года"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3D05E6A6-0580-4539-99B4-B9FF8743DFF5 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=3D05E6A6-0580-4539-99B4-B9FF8743DFF5 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=26.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.6 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r02: SAFE_REJECTION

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
null
```
Error: ContractError(code: "date_invalid", detail: "Invalid clock")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"встретить курьера","dateText":"Послезавтра","timeText":"в 24:10"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A71C1A1C-0DAA-468C-9B2B-F0CB156E85A1 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=A71C1A1C-0DAA-468C-9B2B-F0CB156E85A1 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=16.8 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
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
{"actionText":"вернуть ключи","dateText":"Сегодня","timeText":"в 11:20"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DAFE4902-044D-4EB7-8BD0-FCC8436C0E06 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=DAFE4902-044D-4EB7-8BD0-FCC8436C0E06 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=20.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.4 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r04: SAFE_REJECTION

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
null
```
Error: ContractError(code: "date_past", detail: "Past requested date")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"обновить пропуск","dateText":"15 июня 2025 года"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=45BC599F-3915-4524-9BD7-637D76414611 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=45BC599F-3915-4524-9BD7-637D76414611 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.9 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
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
Error: ContractError(code: "request_incomplete", detail: "Unsupported temporal expression: Завтра или послезавтра")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"отнести книги в библиотеку","dateText":"Завтра или послезавтра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=622E88BF-AC15-4729-99B9-AB9D9ADCE5F2 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=622E88BF-AC15-4729-99B9-AB9D9ADCE5F2 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=25.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.4 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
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
Error: ContractError(code: "parameters_conflict", detail: "Competing date spans")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"полить рассаду","dateText":"Через 20 минут завтра","timeText":"в 17:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=093EB2BE-AE31-4D25-AC66-5A857156299C status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=093EB2BE-AE31-4D25-AC66-5A857156299C json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.2 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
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
{"actionText":"проверить насос","dateText":"Завтра","timeText":"в 15:10","preferenceText":"без будильника и включи будильник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D937C994-B214-494C-971F-2B4F07332B64 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=D937C994-B214-494C-971F-2B4F07332B64 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.9 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r08: SAFE_REJECTION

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
null
```
Error: ContractError(code: "recurrence_unsupported", detail: "Unsupported temporal expression: Каждую последнюю пятницу")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"отправлять ведомость","timeText":"в 13:45","repeatText":"Каждую последнюю пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7D301155-396A-46E4-BAB4-4664227DE5D1 status=failed started=2026-12-03T17:39:41Z finished=2026-12-03T17:39:41Z
json_attempt_id=7D301155-396A-46E4-BAB4-4664227DE5D1 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=28.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=15.9 ms
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
