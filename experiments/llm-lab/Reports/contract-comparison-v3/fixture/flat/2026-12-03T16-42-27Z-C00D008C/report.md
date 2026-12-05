# LLM Lab 2026-12-03T16-42-27Z-C00D008C

Contract: flat-0.6.0.6. Fixed contexts; exact final draft comparison.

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
{"title":"Сходить в магазин","dayOffset":0,"hour":0,"relativeMinutes":0,"issues":[]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A0716B50-30C3-443F-AD3F-4C83EEEBC773 status=success started=2026-12-03T16:42:27Z finished=2026-12-03T16:42:28Z
json_attempt_id=A0716B50-30C3-443F-AD3F-4C83EEEBC773 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=undated_zero_placeholders_removed
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=85.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=40.1 ms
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
{"title":"Позвонить маме"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9AE484D7-7F6F-47BC-AE05-4C306E4C7FF2 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=9AE484D7-7F6F-47BC-AE05-4C306E4C7FF2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=63.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=36.6 ms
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
{"title":"Убрать комнату"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CCD854D9-5E96-48D5-B5C7-584AECD00940 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=CCD854D9-5E96-48D5-B5C7-584AECD00940 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=68.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=44.1 ms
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
{"title":"Купить молока","dayOffset":1,"hour":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=778C9A27-88CF-4B04-8F56-1A416929E223 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=778C9A27-88CF-4B04-8F56-1A416929E223 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=100.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=54.3 ms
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
{"title":"Купить хлеб","dayOffset":1,"hour":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=45F28C8B-CA29-4A3B-92C3-88A948FE1400 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=45F28C8B-CA29-4A3B-92C3-88A948FE1400 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=79.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.6 ms validation=37.7 ms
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
{"title":"Позвонить Кире","dayOffset":1,"hour":12}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9D00D282-1F38-4278-9FE4-D11F644CE847 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=9D00D282-1F38-4278-9FE4-D11F644CE847 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=75.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=36.8 ms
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
{"title":"Позвонить Кире","dayOffset":1,"hour":12}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=87A4C0AE-32FF-470C-869D-B5C1068B2896 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=87A4C0AE-32FF-470C-869D-B5C1068B2896 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=70.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=34.9 ms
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
{"title":"Позвонить маме","dayOffset":1,"hour":9,"minute":30}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CD91556E-B70E-45AB-A1D1-C59CD3CDE4D6 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=CD91556E-B70E-45AB-A1D1-C59CD3CDE4D6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=71.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=35.3 ms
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
{"title":"Проверить почту","dayOffset":1,"hour":14,"minute":5}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B8D484B1-0B10-4217-9DF5-847F17DB0D7E status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=B8D484B1-0B10-4217-9DF5-847F17DB0D7E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=73.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=35.6 ms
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
{"title":"Забрать посылку","dayOffset":2,"hour":18}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=32ECFD40-4619-43F5-AB9A-F20497B59EE8 status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=32ECFD40-4619-43F5-AB9A-F20497B59EE8 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=147.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=111.9 ms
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
{"title":"Позвонить маме","dayOffset":0,"hour":18}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AD6FB849-3361-48AB-A4A9-C8237B03A66E status=success started=2026-12-03T16:42:28Z finished=2026-12-03T16:42:28Z
json_attempt_id=AD6FB849-3361-48AB-A4A9-C8237B03A66E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=109.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=52.8 ms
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
{"title":"Будильник","hour":20,"alarm":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4DD2CDDC-CF3B-4086-B4C8-F00CD662B95E status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=4DD2CDDC-CF3B-4086-B4C8-F00CD662B95E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=timeOnly sampler=greedy
request_total=90.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=45.3 ms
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
{"title":"Позвонить маме","hour":8}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A61B8F9D-F06E-4194-9EB8-848F7E7979F2 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=A61B8F9D-F06E-4194-9EB8-848F7E7979F2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=timeOnly sampler=greedy
request_total=73.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=35.1 ms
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
{"title":"Проверить прибор","hour":0,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5F3A1991-1049-42BD-9DE3-C8A8CA0A2F1D status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=5F3A1991-1049-42BD-9DE3-C8A8CA0A2F1D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=timeOnly sampler=greedy
request_total=79.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=40.1 ms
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
{"title":"Проверить прибор","dayOffset":1,"hour":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F2DE1792-15E4-4DCE-9ADA-B85F03EF1F6C status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=F2DE1792-15E4-4DCE-9ADA-B85F03EF1F6C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=83.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=44.9 ms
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
{"title":"Купить молока","month":12,"day":3}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1EE100BE-DD9C-44DF-BEFD-EA0B5CA718B1 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=1EE100BE-DD9C-44DF-BEFD-EA0B5CA718B1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=dayOnly sampler=greedy
request_total=92.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=48.5 ms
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
{"title":"Купить подарки","month":12,"day":25,"hour":14,"minute":30}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=86E79179-E95F-44CF-B9DB-9ECBA2968895 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=86E79179-E95F-44CF-B9DB-9ECBA2968895 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=82.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=39.7 ms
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
{"title":"Проверить духовку","relativeMinutes":45}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CF3A938C-C1BF-472F-9384-AE8D695FEE47 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=CF3A938C-C1BF-472F-9384-AE8D695FEE47 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=86.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=45.2 ms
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
{"title":"Позвонить маме","relativeMinutes":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=42380C53-326F-4A75-8534-5BEDE48C427D status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=42380C53-326F-4A75-8534-5BEDE48C427D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=70.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=32.4 ms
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
{"title":"Проверить почту","relativeMinutes":60}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BD2BEF28-5AE3-4E75-A51A-E7F4D9274906 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=BD2BEF28-5AE3-4E75-A51A-E7F4D9274906 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=64.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=31.7 ms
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
{"title":"Надеть штаны","hour":8,"repeatUnit":"weekdays","interval":1,"weekdays":[2]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CF38D806-1B9A-422E-A0D1-BD7002742A86 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=CF38D806-1B9A-422E-A0D1-BD7002742A86 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=42.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=21.3 ms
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
{"title":"Поливать цветы","hour":14,"repeatUnit":"weekdays","interval":1,"weekdays":[3]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0C5EF85B-87F0-4241-86D9-7F93A01D3586 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=0C5EF85B-87F0-4241-86D9-7F93A01D3586 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=41.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=19.7 ms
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
{"title":"Поливать цветы","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[4]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=16CE0DB8-2D60-4488-B324-EF95116D19FD status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:29Z
json_attempt_id=16CE0DB8-2D60-4488-B324-EF95116D19FD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=44.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=23.6 ms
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
{"title":"Поливать цветы","hour":18,"repeatUnit":"weekdays","interval":1,"weekdays":[5]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0AC8CE54-ACCA-4386-B6D8-831EBF0CE892 status=success started=2026-12-03T16:42:29Z finished=2026-12-03T16:42:30Z
json_attempt_id=0AC8CE54-ACCA-4386-B6D8-831EBF0CE892 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=42.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=19.6 ms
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
{"title":"Поливать цветы","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[5],"dayOffset":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=76AEF520-7344-43DC-9F91-240B3C75062F status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=76AEF520-7344-43DC-9F91-240B3C75062F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=weekdays_corrected_from_source; weekly_unspoken_start_removed
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=44.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=20.8 ms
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
{"title":"Поливать цветы","hour":9,"repeatUnit":"weekdays","interval":1,"weekdays":[7]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CE75DC86-585F-45B7-8D4F-1C2F28E9E214 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=CE75DC86-585F-45B7-8D4F-1C2F28E9E214 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=42.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=21.2 ms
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
{"title":"Позвонить маме","hour":12,"repeatUnit":"weekdays","interval":1,"weekdays":[1]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FB5C6AF2-8711-4B51-89D8-90268C2CF421 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=FB5C6AF2-8711-4B51-89D8-90268C2CF421 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=41.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=20.0 ms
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
{"title":"Заносить спорт","hour":9,"weekdays":[2,6],"monthDay":1}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2DB9993A-8C20-40D0-B927-F998990EA9B4 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=2DB9993A-8C20-40D0-B927-F998990EA9B4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=weekly_unspoken_month_day_removed; weekdays_rule_inferred_from_source; weekly_interval_corrected_from_source; action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=45.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=22.7 ms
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
{"title":"Делать зарядку","hour":9,"repeatUnit":"days","interval":1}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E3545A42-652A-4776-86D2-65B8CE96E8A7 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=E3545A42-652A-4776-86D2-65B8CE96E8A7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=17.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=12.1 ms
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
{"title":"Поливать цветы","hour":9,"repeatUnit":"days","interval":3}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1DDF26B8-75E5-4A17-AFAD-393911D2259C status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=1DDF26B8-75E5-4A17-AFAD-393911D2259C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=15.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=9.7 ms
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
{"title":"Проверить отчёт","hour":15,"repeatUnit":"weeks","interval":2}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1EA613FE-B593-4668-8554-3BE592274245 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=1EA613FE-B593-4668-8554-3BE592274245 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=18.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=11.0 ms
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
{"title":"Оплатить счёт","repeatUnit":"months","interval":1,"monthDay":5}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C30A028A-6C9B-4400-8841-0D71A275149B status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=C30A028A-6C9B-4400-8841-0D71A275149B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=17.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.7 ms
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
{"title":"Проверять прибор","repeatUnit":"hours","interval":2}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=EF9C9453-ACC6-4853-8DAD-B150092E21D0 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=EF9C9453-ACC6-4853-8DAD-B150092E21D0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=14.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=9.2 ms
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
{"title":"Проверять прибор","repeatUnit":"minutes","interval":5}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AEFD81B0-AAAC-4D72-943E-916879B50677 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=AEFD81B0-AAAC-4D72-943E-916879B50677 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=17.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.3 ms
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
{"title":"Купить хлеб","dayOffset":1,"hour":10,"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=15372389-FBE2-491F-AFD1-0B9EC79C13FC status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=15372389-FBE2-491F-AFD1-0B9EC79C13FC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=79.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=42.0 ms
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
{"title":"Проверить духовку","hour":20,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CCC9A3FF-B942-4B94-85E8-F5EBB9DEC100 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=CCC9A3FF-B942-4B94-85E8-F5EBB9DEC100 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=timeOnly sampler=greedy
request_total=72.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=32.4 ms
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
{"title":"Купить хлеб","dayOffset":1,"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=078BA918-F826-4E2D-A333-4BC228FAA2F1 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=078BA918-F826-4E2D-A333-4BC228FAA2F1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=dayOnly sampler=greedy
request_total=66.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=33.8 ms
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
{"title":"Купить молока","month":12,"day":3}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2CDE9300-A6A0-40EA-BDE4-32D76856B33F status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=2CDE9300-A6A0-40EA-BDE4-32D76856B33F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=dayOnly sampler=greedy
request_total=62.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=31.3 ms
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
{"title":"Купить молока","month":12,"day":3,"calendar":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=72945390-7210-480B-BAFC-2D5D774793B7 status=success started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=72945390-7210-480B-BAFC-2D5D774793B7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=dayOnly sampler=greedy
request_total=66.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=31.7 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить билеты","month":2,"day":30}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=37FCF2D3-8FAF-4FB1-8976-551423B1451F status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=37FCF2D3-8FAF-4FB1-8976-551423B1451F json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=43 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=46.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=26.7 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Выключить плиту","relativeMinutes":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=47BB6B5E-3AF2-4C3F-BDF2-74981F1710E6 status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=47BB6B5E-3AF2-4C3F-BDF2-74981F1710E6 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=60 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=22.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=3.7 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверять прибор","repeatUnit":"minutes","interval":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5A153BEA-4712-4E8D-8A8A-C122F7E2E905 status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=5A153BEA-4712-4E8D-8A8A-C122F7E2E905 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=57 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=7.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=2.2 ms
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
Error: clarify

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить отчёт","issues":["unsupported_recurrence"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E0AD611E-DA96-4041-8482-CAA053FE76C6 status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=E0AD611E-DA96-4041-8482-CAA053FE76C6 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=93 retry_of=none retry_count=0
reason=request_incomplete
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=7.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=2.4 ms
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
Error: modelIssues(["ambiguous"])

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=78C38631-00EA-4A5A-AB92-F689AF602DAA status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=78C38631-00EA-4A5A-AB92-F689AF602DAA json_is_current=true
engine=Local LLM stage=semanticValidation code=model_reported_issues
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=59 retry_of=none retry_count=0
reason=Model issues: ambiguous
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=46.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=27.6 ms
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
Error: past

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","dayOffset":0,"hour":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2E607102-4B9E-47D9-A9AB-80E93A6F527E status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=2E607102-4B9E-47D9-A9AB-80E93A6F527E json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=51 retry_of=none retry_count=0
reason=date_past
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=48.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=28.0 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","dayOffset":1,"hour":25}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=27826B01-5E18-4AE8-875A-8D5FB71C0599 status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:30Z
json_attempt_id=27826B01-5E18-4AE8-875A-8D5FB71C0599 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=43 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=47.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=27.5 ms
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
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить Кире","dayOffset":1,"hour":12,"relativeMinutes":45}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E7E9715F-6E05-46D3-B89D-DEB5D5CE112F status=failed started=2026-12-03T16:42:30Z finished=2026-12-03T16:42:31Z
json_attempt_id=E7E9715F-6E05-46D3-B89D-DEB5D5CE112F json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=89 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=48.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=27.7 ms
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
Error: past

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить молока","month":11,"day":30}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=757798F7-E0FD-4475-99FC-F2BE1FD8E460 status=failed started=2026-12-03T16:42:31Z finished=2026-12-03T16:42:31Z
json_attempt_id=757798F7-E0FD-4475-99FC-F2BE1FD8E460 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=41 retry_of=none retry_count=0
reason=date_past
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=46.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=26.5 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","year":2027,"month":3,"day":14,"hour":2,"minute":30}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E47D6DC9-FAC0-40B2-ABE3-80B98C3C6749 status=failed started=2026-12-03T16:42:31Z finished=2026-12-03T16:42:31Z
json_attempt_id=E47D6DC9-FAC0-40B2-ABE3-80B98C3C6749 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=58 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=49.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=29.6 ms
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
{"title":"Забрать посылку","dayOffset":1,"hour":18}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DF4F5942-2AB3-4902-85C7-8A2885EAF3E3 status=success started=2026-12-03T16:42:31Z finished=2026-12-03T16:42:31Z
json_attempt_id=DF4F5942-2AB3-4902-85C7-8A2885EAF3E3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=67.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=33.8 ms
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
{"title":"Купить молока","dayOffset":1,"hour":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3A1EAB3A-757F-4B0D-8159-BC960291D1BE status=success started=2026-12-03T16:42:31Z finished=2026-12-03T16:42:31Z
json_attempt_id=3A1EAB3A-757F-4B0D-8159-BC960291D1BE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=71.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=37.5 ms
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
