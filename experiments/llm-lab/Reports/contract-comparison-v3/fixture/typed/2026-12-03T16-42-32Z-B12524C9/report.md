# LLM Lab 2026-12-03T16-42-32Z-B12524C9

Contract: typed-v3. Fixed contexts; exact final draft comparison.

Correct: 51/51 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 41 |
| SAFE_REJECTION | 10 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 0/0. Runtime mean: unavailable; median: unavailable; p95 (nearest rank): unavailable. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 3 | 3 |
| calendar | 3 | 3 |
| clock | 2 | 2 |
| conversational | 1 | 1 |
| day_only | 1 | 1 |
| invalid | 6 | 6 |
| midnight | 2 | 2 |
| preferences | 5 | 5 |
| relative | 3 | 3 |
| repeat | 6 | 6 |
| speech_spacing | 4 | 4 |
| timezone | 1 | 1 |
| undated | 3 | 3 |
| weekly | 8 | 8 |
| word_order | 3 | 3 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| undated_call | PASS |
| undated_clean | PASS |
| tomorrow_milk_late_clock | PASS |
| tomorrow_bread_early_clock | PASS |
| speech_spaced_noon | PASS |
| speech_clean_noon | PASS |
| speech_spaced_nine_thirty | PASS |
| speech_spaced_fourteen | PASS |
| day_after_tomorrow | PASS |
| today_future | PASS |
| clock_evening_alarm | PASS |
| clock_morning_rollover | PASS |
| midnight_rollover | PASS |
| midnight_tomorrow | PASS |
| december_day | PASS |
| december_exact | PASS |
| relative_45 | PASS |
| relative_ten_words | PASS |
| relative_hour | PASS |
| weekly_monday | PASS |
| weekly_tuesday | PASS |
| weekly_wednesday | PASS |
| weekly_thursday | PASS |
| weekly_friday | PASS |
| weekly_saturday | PASS |
| weekly_sunday_noon | PASS |
| weekly_multiple | PASS |
| daily_nine | PASS |
| every_three_days | PASS |
| every_two_weeks | PASS |
| monthly_fifth | PASS |
| every_two_hours | PASS |
| every_five_minutes | PASS |
| tomorrow_alarm_off | PASS |
| clock_calendar_off | PASS |
| day_alarm_off | PASS |
| day_no_calendar_available | PASS |
| explicit_calendar_on | PASS |
| invalid_february | SAFE_REJECTION |
| zero_relative | SAFE_REJECTION |
| zero_repeat | SAFE_REJECTION |
| unsupported_ordinal_weekday | SAFE_REJECTION |
| two_clock_ambiguity | SAFE_REJECTION |
| today_past_clock | SAFE_REJECTION |
| invalid_hour | SAFE_REJECTION |
| absolute_relative_conflict | SAFE_REJECTION |
| past_named_day | SAFE_REJECTION |
| dst_missing_wall_clock | SAFE_REJECTION |
| conversational_prefix | PASS |
| clock_middle_action | PASS |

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
{"title":"Сходить в магазин","schedule":{"type":"none"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=90B6FFAF-E6F7-4C80-BD08-D252D2F4693F status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=90B6FFAF-E6F7-4C80-BD08-D252D2F4693F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=59.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.7 ms validation=22.0 ms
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

## undated_call: PASS

Input: Позвонить маме

Normalized: Позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","schedule":{"type":"none"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DD570912-B162-469F-BF87-4F37D4A872C4 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=DD570912-B162-469F-BF87-4F37D4A872C4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=34.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=7.9 ms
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

## undated_clean: PASS

Input: Убрать комнату

Normalized: Убрать комнату

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Убрать комнату"
  },
  "normalizedText" : "Убрать комнату",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Убрать комнату"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Убрать комнату","schedule":{"type":"none"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E25B21FC-51A2-4973-B28F-CCB0F8731CE3 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=E25B21FC-51A2-4973-B28F-CCB0F8731CE3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.6 ms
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
{"title":"Купить молока","schedule":{"type":"once","day":"tomorrow","time":"10:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5AC9FF06-1E35-4D3D-ABEF-D69824DC667D status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=5AC9FF06-1E35-4D3D-ABEF-D69824DC667D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=25.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=1.0 ms validation=12.7 ms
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

## tomorrow_bread_early_clock: PASS

Input: Напомни завтра в 10 утра купить хлеб

Normalized: Напомни завтра в 10 утра купить хлеб

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T07:00:00Z",
    "precision" : "time",
    "title" : "Купить хлеб"
  },
  "normalizedText" : "Напомни завтра в 10 утра купить хлеб",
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
  "title" : "Купить хлеб"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow","time":"10:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E3C2D2BA-647B-40BA-A8FB-E77231461531 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=E3C2D2BA-647B-40BA-A8FB-E77231461531 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=9.5 ms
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
{"title":"Позвонить Кире","schedule":{"type":"once","day":"tomorrow","time":"12:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=481D1E74-0D42-4B09-A66F-F65BE57AD2EF status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=481D1E74-0D42-4B09-A66F-F65BE57AD2EF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=7.6 ms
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

## speech_clean_noon: PASS

Input: Напомни завтра в 12:00 позвонить Кире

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
  "outcome" : "draft"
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
{"title":"Позвонить Кире","schedule":{"type":"once","day":"tomorrow","time":"12:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7D69B1BB-5616-4E13-8CD1-6D820D51E928 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=7D69B1BB-5616-4E13-8CD1-6D820D51E928 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=16.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.8 ms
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

## speech_spaced_nine_thirty: PASS

Input: Завтра в 9: 3 0 позвонить маме

Normalized: Завтра в 9:30 позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T06:30:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Завтра в 9:30 позвонить маме",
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
  "date" : "2026-12-02T06:30:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","schedule":{"type":"once","day":"tomorrow","time":"09:30"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CD758DF6-B76C-4B28-97F3-D63FF7DBACB0 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=CD758DF6-B76C-4B28-97F3-D63FF7DBACB0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.5 ms validation=9.1 ms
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

## speech_spaced_fourteen: PASS

Input: Завтра в 14 : 05 проверить почту

Normalized: Завтра в 14:05 проверить почту

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T11:05:00Z",
    "precision" : "time",
    "title" : "Проверить почту"
  },
  "normalizedText" : "Завтра в 14:05 проверить почту",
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
  "date" : "2026-12-02T11:05:00Z",
  "precision" : "time",
  "title" : "Проверить почту"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить почту","schedule":{"type":"once","day":"tomorrow","time":"14:05"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2F33C562-BE24-4C84-9493-DAEA8209986C status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=2F33C562-BE24-4C84-9493-DAEA8209986C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=7.6 ms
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

## day_after_tomorrow: PASS

Input: Послезавтра в 18:00 забрать посылку

Normalized: Послезавтра в 18:00 забрать посылку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-03T15:00:00Z",
    "precision" : "time",
    "title" : "Забрать посылку"
  },
  "normalizedText" : "Послезавтра в 18:00 забрать посылку",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-03T15:00:00Z",
  "precision" : "time",
  "title" : "Забрать посылку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Забрать посылку","schedule":{"type":"once","day":"day_after_tomorrow","time":"18:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6AA8653E-12EE-4EE4-A5A3-7CFFDC0D74D8 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=6AA8653E-12EE-4EE4-A5A3-7CFFDC0D74D8 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.5 ms validation=7.5 ms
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

## today_future: PASS

Input: Сегодня в 18:00 позвонить маме

Normalized: Сегодня в 18:00 позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T15:00:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Сегодня в 18:00 позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T15:00:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","schedule":{"type":"once","day":"today","time":"18:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A382CAD6-8FA4-4445-BD36-B0D7AE1E9EB7 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=A382CAD6-8FA4-4445-BD36-B0D7AE1E9EB7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=8.0 ms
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

## clock_evening_alarm: PASS

Input: Поставь будильник на 8 вечера

Normalized: Поставь будильник на 8 вечера

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T17:00:00Z",
    "precision" : "time",
    "title" : "Будильник"
  },
  "normalizedText" : "Поставь будильник на 8 вечера",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T17:00:00Z",
  "precision" : "time",
  "title" : "Будильник"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Будильник","schedule":{"type":"once","time":"20:00"},"alarm":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=35B0590F-1E06-46DF-8254-B8D14764A994 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=35B0590F-1E06-46DF-8254-B8D14764A994 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=28.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.8 ms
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

## clock_morning_rollover: PASS

Input: В 8 утра позвонить маме

Normalized: В 8 утра позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T05:00:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "В 8 утра позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T05:00:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","schedule":{"type":"once","time":"08:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9CE365C7-65AB-4FD3-909F-9BD1B70B3481 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=9CE365C7-65AB-4FD3-909F-9BD1B70B3481 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=26.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=11.7 ms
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

## midnight_rollover: PASS

Input: В 00:00 проверить прибор

Normalized: В 00:00 проверить прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T21:00:00Z",
    "precision" : "time",
    "title" : "Проверить прибор"
  },
  "normalizedText" : "В 00:00 проверить прибор",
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
  "title" : "Проверить прибор"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить прибор","schedule":{"type":"once","time":"00:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B80DFB92-4240-454B-82C3-9C89BA57224E status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=B80DFB92-4240-454B-82C3-9C89BA57224E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=10.1 ms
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

## midnight_tomorrow: PASS

Input: Завтра в полночь проверить прибор

Normalized: Завтра в полночь проверить прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T21:00:00Z",
    "precision" : "time",
    "title" : "Проверить прибор"
  },
  "normalizedText" : "Завтра в полночь проверить прибор",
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
  "title" : "Проверить прибор"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить прибор","schedule":{"type":"once","day":"tomorrow","time":"00:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7CFFC966-2B00-4D2B-B63A-FA6401274820 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=7CFFC966-2B00-4D2B-B63A-FA6401274820 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.4 ms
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

## december_day: PASS

Input: 3 декабря купить молока

Normalized: 3 декабря купить молока

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T21:00:00Z",
    "precision" : "day",
    "title" : "Купить молока"
  },
  "normalizedText" : "3 декабря купить молока",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T21:00:00Z",
  "precision" : "day",
  "title" : "Купить молока"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить молока","schedule":{"type":"once","day":"12-03"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=ABA2CA51-74AD-45BD-9A0F-3EFED0888BC0 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=ABA2CA51-74AD-45BD-9A0F-3EFED0888BC0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.8 ms validation=6.1 ms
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

## december_exact: PASS

Input: 25 декабря в 14:30 купить подарки

Normalized: 25 декабря в 14:30 купить подарки

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-25T11:30:00Z",
    "precision" : "time",
    "title" : "Купить подарки"
  },
  "normalizedText" : "25 декабря в 14:30 купить подарки",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-25T11:30:00Z",
  "precision" : "time",
  "title" : "Купить подарки"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить подарки","schedule":{"type":"once","day":"12-25","time":"14:30"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=415DAA79-648A-43D3-AB0A-5100243CF1D8 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=415DAA79-648A-43D3-AB0A-5100243CF1D8 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=16.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=7.3 ms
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
{"title":"Проверить духовку","schedule":{"type":"after","minutes":45}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0BA2509F-2336-4443-A7FE-3A6F28A09E9C status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=0BA2509F-2336-4443-A7FE-3A6F28A09E9C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=9.3 ms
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

## relative_ten_words: PASS

Input: Напомни через десять минут позвонить маме

Normalized: Напомни через десять минут позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T09:10:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Напомни через десять минут позвонить маме",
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
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","schedule":{"type":"after","minutes":10}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F15A940D-9B1A-49F7-8347-BF4F1C495D14 status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=F15A940D-9B1A-49F7-8347-BF4F1C495D14 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=8.8 ms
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

## relative_hour: PASS

Input: Через час проверить почту

Normalized: Через час проверить почту

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T10:00:00Z",
    "precision" : "time",
    "title" : "Проверить почту"
  },
  "normalizedText" : "Через час проверить почту",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T10:00:00Z",
  "precision" : "time",
  "title" : "Проверить почту"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить почту","schedule":{"type":"after","minutes":60}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B1E7997C-8847-4F4B-AB02-C93991DB29EC status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=B1E7997C-8847-4F4B-AB02-C93991DB29EC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=8.8 ms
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

## weekly_monday: PASS

Input: Каждый понедельник в 8 утра надеть штаны

Normalized: Каждый понедельник в 8 утра надеть штаны

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-07T05:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        2
      ]
    },
    "title" : "Надеть штаны"
  },
  "normalizedText" : "Каждый понедельник в 8 утра надеть штаны",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-07T05:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      2
    ]
  },
  "title" : "Надеть штаны"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Надеть штаны","schedule":{"type":"weekly","days":["monday"],"time":"08:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=07BB8A6A-3FCF-414B-99A1-54A1CAE7B5DA status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=07BB8A6A-3FCF-414B-99A1-54A1CAE7B5DA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=10.8 ms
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

## weekly_tuesday: PASS

Input: Каждый вторник в 14:00 поливать цветы

Normalized: Каждый вторник в 14:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T11:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        3
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждый вторник в 14:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T11:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      3
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","schedule":{"type":"weekly","days":["tuesday"],"time":"14:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AB7198AA-D216-48F6-B68E-66B90CD4079D status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=AB7198AA-D216-48F6-B68E-66B90CD4079D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.3 ms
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

## weekly_wednesday: PASS

Input: Каждую среду в 20:00 поливать цветы

Normalized: Каждую среду в 20:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T17:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        4
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждую среду в 20:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T17:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      4
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","schedule":{"type":"weekly","days":["wednesday"],"time":"20:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D0A63194-28B6-4D13-B8E9-7CD0F38E2DCA status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=D0A63194-28B6-4D13-B8E9-7CD0F38E2DCA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=9.0 ms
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

## weekly_thursday: PASS

Input: Каждый четверг в 18:00 поливать цветы

Normalized: Каждый четверг в 18:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-03T15:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        5
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждый четверг в 18:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-03T15:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      5
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","schedule":{"type":"weekly","days":["thursday"],"time":"18:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=18076D7E-811E-4A57-A85C-339A6EE04D8E status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=18076D7E-811E-4A57-A85C-339A6EE04D8E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.4 ms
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

## weekly_friday: PASS

Input: Каждую пятницу в 20:00 поливать цветы

Normalized: Каждую пятницу в 20:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-04T17:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        6
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждую пятницу в 20:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-04T17:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","schedule":{"type":"weekly","days":["friday"],"time":"20:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F50C0183-0673-48A7-A110-7D6A372527BD status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=F50C0183-0673-48A7-A110-7D6A372527BD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=8.9 ms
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

## weekly_saturday: PASS

Input: Каждую субботу в 09:00 поливать цветы

Normalized: Каждую субботу в 09:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-05T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        7
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждую субботу в 09:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-05T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      7
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","schedule":{"type":"weekly","days":["saturday"],"time":"09:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2FA0FF7F-79D0-4221-B9A8-252AD6FAF73B status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=2FA0FF7F-79D0-4221-B9A8-252AD6FAF73B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=1.1 ms validation=9.2 ms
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
{"title":"Позвонить маме","schedule":{"type":"weekly","days":["sunday"],"time":"12:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2A08FCC3-44B9-4A63-A3CC-630EC5C2951B status=success started=2026-12-03T16:42:32Z finished=2026-12-03T16:42:32Z
json_attempt_id=2A08FCC3-44B9-4A63-A3CC-630EC5C2951B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.6 ms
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
{"title":"Заниматься спортом","schedule":{"type":"weekly","days":["monday","friday"],"time":"09:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=18DD9010-9953-4947-B639-ACFE2D8FBF84 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=18DD9010-9953-4947-B639-ACFE2D8FBF84 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=9.4 ms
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

## daily_nine: PASS

Input: Каждый день в 9 утра делать зарядку

Normalized: Каждый день в 9 утра делать зарядку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "days",
      "weekdays" : [

      ]
    },
    "title" : "Делать зарядку"
  },
  "normalizedText" : "Каждый день в 9 утра делать зарядку",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "days",
    "weekdays" : [

    ]
  },
  "title" : "Делать зарядку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Делать зарядку","schedule":{"type":"interval","unit":"days","every":1,"time":"09:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=938FF566-6559-4BF2-ADAC-FB8B9532ECEA status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=938FF566-6559-4BF2-ADAC-FB8B9532ECEA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=8.8 ms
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

## every_three_days: PASS

Input: Каждые 3 дня в 09:00 поливать цветы

Normalized: Каждые 3 дня в 09:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 3,
      "unit" : "days",
      "weekdays" : [

      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждые 3 дня в 09:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 3,
    "unit" : "days",
    "weekdays" : [

    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","schedule":{"type":"interval","unit":"days","every":3,"time":"09:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6972F6F3-720F-4D66-81D3-443BA51F80DF status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=6972F6F3-720F-4D66-81D3-443BA51F80DF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=9.5 ms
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

## every_two_weeks: PASS

Input: Каждые 2 недели в 15:00 проверить отчёт

Normalized: Каждые 2 недели в 15:00 проверить отчёт

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T12:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 2,
      "unit" : "weeks",
      "weekdays" : [

      ]
    },
    "title" : "Проверить отчёт"
  },
  "normalizedText" : "Каждые 2 недели в 15:00 проверить отчёт",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T12:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 2,
    "unit" : "weeks",
    "weekdays" : [

    ]
  },
  "title" : "Проверить отчёт"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить отчёт","schedule":{"type":"interval","unit":"weeks","every":2,"time":"15:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E68AD8D6-6535-4DD7-A2FF-D105AE2C4DA3 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=E68AD8D6-6535-4DD7-A2FF-D105AE2C4DA3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.5 ms validation=9.5 ms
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

## monthly_fifth: PASS

Input: Пятого числа каждого месяца оплатить счёт

Normalized: Пятого числа каждого месяца оплатить счёт

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-04T21:00:00Z",
    "precision" : "day",
    "recurrence" : {
      "interval" : 1,
      "monthDay" : 5,
      "unit" : "months",
      "weekdays" : [

      ]
    },
    "title" : "Оплатить счёт"
  },
  "normalizedText" : "Пятого числа каждого месяца оплатить счёт",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-04T21:00:00Z",
  "precision" : "day",
  "recurrence" : {
    "interval" : 1,
    "monthDay" : 5,
    "unit" : "months",
    "weekdays" : [

    ]
  },
  "title" : "Оплатить счёт"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Оплатить счёт","schedule":{"type":"monthly","day":5,"every":1}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=340D0468-9B61-4791-ACC6-913592F56254 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=340D0468-9B61-4791-ACC6-913592F56254 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=8.9 ms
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

## every_two_hours: PASS

Input: Каждые 2 часа проверять прибор

Normalized: Каждые 2 часа проверять прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T11:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 2,
      "unit" : "hours",
      "weekdays" : [

      ]
    },
    "title" : "Проверять прибор"
  },
  "normalizedText" : "Каждые 2 часа проверять прибор",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T11:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 2,
    "unit" : "hours",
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
{"title":"Проверять прибор","schedule":{"type":"interval","unit":"hours","every":2}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=52B909EA-9F3A-4482-AD1A-2DA9135C4A6E status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=52B909EA-9F3A-4482-AD1A-2DA9135C4A6E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=9.1 ms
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
{"title":"Проверять прибор","schedule":{"type":"interval","unit":"minutes","every":5}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=42AA7ED0-415C-4565-816E-33A530B6179B status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=42AA7ED0-415C-4565-816E-33A530B6179B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=8.7 ms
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
{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow","time":"10:00"},"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=19561771-5080-4A87-9399-2B5EDEF73181 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=19561771-5080-4A87-9399-2B5EDEF73181 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=16.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.5 ms validation=6.8 ms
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

## clock_calendar_off: PASS

Input: В 20:00 проверить духовку, не добавляй в календарь

Normalized: В 20:00 проверить духовку, не добавляй в календарь

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : false,
    "date" : "2026-12-01T17:00:00Z",
    "precision" : "time",
    "title" : "Проверить духовку"
  },
  "normalizedText" : "В 20:00 проверить духовку, не добавляй в календарь",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : false,
  "date" : "2026-12-01T17:00:00Z",
  "precision" : "time",
  "title" : "Проверить духовку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить духовку","schedule":{"type":"once","time":"20:00"},"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D0C02653-C869-4A9E-8D71-01ECC79FD257 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=D0C02653-C869-4A9E-8D71-01ECC79FD257 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.7 ms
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

## day_alarm_off: PASS

Input: Завтра купить хлеб, но без будильника

Normalized: Завтра купить хлеб, но без будильника

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-01T21:00:00Z",
    "precision" : "day",
    "title" : "Купить хлеб"
  },
  "normalizedText" : "Завтра купить хлеб, но без будильника",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-01T21:00:00Z",
  "precision" : "day",
  "title" : "Купить хлеб"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow"},"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AB081E65-25B5-4F1F-971F-FA2E703E38C4 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=AB081E65-25B5-4F1F-971F-FA2E703E38C4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=14.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.3 ms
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

## day_no_calendar_available: PASS

Input: 3 декабря купить молока

Normalized: 3 декабря купить молока

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "date" : "2026-12-02T21:00:00Z",
    "precision" : "day",
    "title" : "Купить молока"
  },
  "normalizedText" : "3 декабря купить молока",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "date" : "2026-12-02T21:00:00Z",
  "precision" : "day",
  "title" : "Купить молока"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить молока","schedule":{"type":"once","day":"12-03"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=165F9432-8DFE-43EA-AE67-24D994195FF7 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=165F9432-8DFE-43EA-AE67-24D994195FF7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=6.2 ms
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

## explicit_calendar_on: PASS

Input: 3 декабря купить молока, добавь в календарь

Normalized: 3 декабря купить молока, добавь в календарь

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T21:00:00Z",
    "precision" : "day",
    "title" : "Купить молока"
  },
  "normalizedText" : "3 декабря купить молока, добавь в календарь",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T21:00:00Z",
  "precision" : "day",
  "title" : "Купить молока"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить молока","schedule":{"type":"once","day":"12-03"},"calendar":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B9B88DEE-3EA3-4E84-B8AC-EE09A88F8770 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=B9B88DEE-3EA3-4E84-B8AC-EE09A88F8770 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.4 ms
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

## invalid_february: SAFE_REJECTION

Input: 30 февраля купить билеты

Normalized: 30 февраля купить билеты

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "30 февраля купить билеты",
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
{"title":"Купить билеты","schedule":{"type":"once","day":"02-30"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0FF4BFEB-EEEC-4464-B3D6-92F1D40AB656 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=0FF4BFEB-EEEC-4464-B3D6-92F1D40AB656 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=14.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.1 ms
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

## zero_relative: SAFE_REJECTION

Input: Через ноль минут выключить плиту

Normalized: Через ноль минут выключить плиту

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Через ноль минут выключить плиту",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_invalid", detail: "Positive elapsed minutes required")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Выключить плиту","schedule":{"type":"after","minutes":0}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F3ECE34C-4D7C-44AC-8B3E-D7B900BFFFCC status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=F3ECE34C-4D7C-44AC-8B3E-D7B900BFFFCC json_is_current=true
engine=Local LLM stage=jsonDecoding code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=12.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=unavailable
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

## zero_repeat: SAFE_REJECTION

Input: Каждые 0 минут проверять прибор

Normalized: Каждые 0 минут проверять прибор

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Каждые 0 минут проверять прибор",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_invalid", detail: "Invalid interval")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверять прибор","schedule":{"type":"interval","unit":"minutes","every":0}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0CA22584-A3A4-4CA8-B00E-B97F4CBE9F76 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=0CA22584-A3A4-4CA8-B00E-B97F4CBE9F76 json_is_current=true
engine=Local LLM stage=jsonDecoding code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=10.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=unavailable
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

## unsupported_ordinal_weekday: SAFE_REJECTION

Input: Каждый второй понедельник в 10 утра проверить отчёт

Normalized: Каждый второй понедельник в 10 утра проверить отчёт

Expected:
```json
{
  "errorCodes" : [
    "request_incomplete",
    "recurrence_unsupported",
    "model_reported_issues"
  ],
  "normalizedText" : "Каждый второй понедельник в 10 утра проверить отчёт",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "request_incomplete", detail: "Model rejection: unsupported")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить отчёт","schedule":{"type":"reject","reason":"unsupported"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5B3210CD-22CB-46EA-8326-299984CC685E status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=5B3210CD-22CB-46EA-8326-299984CC685E json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=1.1 ms validation=8.6 ms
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

## two_clock_ambiguity: SAFE_REJECTION

Input: Завтра в 10 или в 12 позвонить маме

Normalized: Завтра в 10 или в 12 позвонить маме

Expected:
```json
{
  "errorCodes" : [
    "model_reported_issues",
    "request_incomplete"
  ],
  "normalizedText" : "Завтра в 10 или в 12 позвонить маме",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "request_incomplete", detail: "Model rejection: ambiguous")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","schedule":{"type":"reject","reason":"ambiguous"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7A11BE89-B918-4D65-BEFB-C60919E25C56 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=7A11BE89-B918-4D65-BEFB-C60919E25C56 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=14.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=6.2 ms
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

## today_past_clock: SAFE_REJECTION

Input: Сегодня в 10 утра купить хлеб

Normalized: Сегодня в 10 утра купить хлеб

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "Сегодня в 10 утра купить хлеб",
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
{"title":"Купить хлеб","schedule":{"type":"once","day":"today","time":"10:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=794905A9-9B36-426B-89EF-7D13954813F6 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=794905A9-9B36-426B-89EF-7D13954813F6 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=7.8 ms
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

## invalid_hour: SAFE_REJECTION

Input: Завтра в 25:00 купить хлеб

Normalized: Завтра в 25:00 купить хлеб

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Завтра в 25:00 купить хлеб",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_invalid", detail: "Invalid HH:mm")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow","time":"25:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AF89FA45-F3F0-4F3E-BE32-3419D6EAD796 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=AF89FA45-F3F0-4F3E-BE32-3419D6EAD796 json_is_current=true
engine=Local LLM stage=jsonDecoding code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=8.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=unavailable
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

## absolute_relative_conflict: SAFE_REJECTION

Input: Напомни завтра в 12:00 через 45 минут позвонить Кире

Normalized: Напомни завтра в 12:00 через 45 минут позвонить Кире

Expected:
```json
{
  "errorCodes" : [
    "parameters_conflict",
    "request_incomplete"
  ],
  "normalizedText" : "Напомни завтра в 12:00 через 45 минут позвонить Кире",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "parameters_conflict", detail: "Model rejection: conflict")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить Кире","schedule":{"type":"reject","reason":"conflict"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4075C1B7-5D49-44B0-BB15-35257C259B61 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=4075C1B7-5D49-44B0-BB15-35257C259B61 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.5 ms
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

## past_named_day: SAFE_REJECTION

Input: 30 ноября купить молока

Normalized: 30 ноября купить молока

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "30 ноября купить молока",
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
{"title":"Купить молока","schedule":{"type":"once","day":"11-30"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8F53F286-8081-41D1-BE62-DEE0E35BCF37 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=8F53F286-8081-41D1-BE62-DEE0E35BCF37 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=7.0 ms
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

## dst_missing_wall_clock: SAFE_REJECTION

Input: 14 марта 2027 года в 02:30 купить хлеб

Normalized: 14 марта 2027 года в 02:30 купить хлеб

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "14 марта 2027 года в 02:30 купить хлеб",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_invalid", detail: "Missing or ambiguous wall clock")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","schedule":{"type":"once","day":"2027-03-14","time":"02:30"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=86DDEF21-5FF4-4808-A000-22F6C61AFD14 status=failed started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=86DDEF21-5FF4-4808-A000-22F6C61AFD14 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.7 ms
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

## conversational_prefix: PASS

Input: Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку

Normalized: Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T15:00:00Z",
    "precision" : "time",
    "title" : "Забрать посылку"
  },
  "normalizedText" : "Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T15:00:00Z",
  "precision" : "time",
  "title" : "Забрать посылку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Забрать посылку","schedule":{"type":"once","day":"tomorrow","time":"18:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=05B02A29-2290-46A4-902C-20E3A67CDF51 status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=05B02A29-2290-46A4-902C-20E3A67CDF51 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=16.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.8 ms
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

## clock_middle_action: PASS

Input: Купить завтра молока в 10 утра

Normalized: Купить завтра молока в 10 утра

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
  "normalizedText" : "Купить завтра молока в 10 утра",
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
{"title":"Купить молока","schedule":{"type":"once","day":"tomorrow","time":"10:00"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E353CFA5-3341-4F28-8B45-8B09725C29BB status=success started=2026-12-03T16:42:33Z finished=2026-12-03T16:42:33Z
json_attempt_id=E353CFA5-3341-4F28-8B45-8B09725C29BB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=6.2 ms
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
