# LLM Lab 2026-12-03T16-42-34Z-9CE026BE

Contract: spans-v3. Fixed contexts; exact final draft comparison.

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
{"actionText":"Сходить в магазин"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=09E7FED7-C7D4-4C20-8BAF-9FD70F9D5BD0 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=09E7FED7-C7D4-4C20-8BAF-9FD70F9D5BD0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=45.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=16.0 ms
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
{"actionText":"Позвонить маме"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=498B77BF-0480-4594-8752-F842A272FBFE status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=498B77BF-0480-4594-8752-F842A272FBFE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=25.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.6 ms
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
{"actionText":"Убрать комнату"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=38F92DF1-E93E-4E48-A80E-6620C492CF90 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=38F92DF1-E93E-4E48-A80E-6620C492CF90 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=9.4 ms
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
{"actionText":"купить молока","dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=07BDC6A8-1A89-4E2F-8103-CCA8D19C48A1 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=07BDC6A8-1A89-4E2F-8103-CCA8D19C48A1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.8 ms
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
{"actionText":"купить хлеб","dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4C6C62DB-935A-439C-8966-FD882A261755 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=4C6C62DB-935A-439C-8966-FD882A261755 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.4 ms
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
{"actionText":"позвонить Кире","dateText":"завтра","timeText":"в 12:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D2B43713-CED1-4033-8450-8E42C362043D status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=D2B43713-CED1-4033-8450-8E42C362043D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.2 ms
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
{"actionText":"позвонить Кире","dateText":"завтра","timeText":"в 12:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4800FC0E-1983-4065-9706-0797EFC42953 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=4800FC0E-1983-4065-9706-0797EFC42953 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.1 ms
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
{"actionText":"позвонить маме","dateText":"Завтра","timeText":"в 9:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=35EDBA6D-B238-4FC9-B897-CF2F02D13D5E status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=35EDBA6D-B238-4FC9-B897-CF2F02D13D5E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.1 ms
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
{"actionText":"проверить почту","dateText":"Завтра","timeText":"в 14:05"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C2571CF0-52BC-4808-8F2C-F8A53250A51B status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=C2571CF0-52BC-4808-8F2C-F8A53250A51B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.5 ms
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
{"actionText":"забрать посылку","dateText":"Послезавтра","timeText":"в 18:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4839D0F0-5BEF-418B-9BF1-A1244314BC94 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=4839D0F0-5BEF-418B-9BF1-A1244314BC94 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.0 ms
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
{"actionText":"позвонить маме","dateText":"Сегодня","timeText":"в 18:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A0961E48-71F5-4A80-872C-B4A7C84753DE status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=A0961E48-71F5-4A80-872C-B4A7C84753DE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.2 ms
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
{"actionText":"Поставь будильник","timeText":"на 8 вечера"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9EE22BBE-3795-4C17-8C84-3FD9F3F3AD40 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=9EE22BBE-3795-4C17-8C84-3FD9F3F3AD40 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=25.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.7 ms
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
{"actionText":"позвонить маме","timeText":"В 8 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4F03676A-2056-4FF4-9559-5380F9A90C07 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=4F03676A-2056-4FF4-9559-5380F9A90C07 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.3 ms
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
{"actionText":"проверить прибор","timeText":"В 00:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=902417D6-F98F-47AC-899D-B01255026049 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=902417D6-F98F-47AC-899D-B01255026049 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=31.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=18.2 ms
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
{"actionText":"проверить прибор","dateText":"Завтра","timeText":"в полночь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D0B0562B-77B6-49E7-A9E2-F93704777DA1 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=D0B0562B-77B6-49E7-A9E2-F93704777DA1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=31.0 ms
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
{"actionText":"купить молока","dateText":"3 декабря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5CE0A57C-C2B5-4FE0-9C62-FD0302C24D55 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=5CE0A57C-C2B5-4FE0-9C62-FD0302C24D55 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.8 ms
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
{"actionText":"купить подарки","dateText":"25 декабря","timeText":"в 14:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C6A884EE-18E4-4539-AF2D-9A25FE46EC45 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=C6A884EE-18E4-4539-AF2D-9A25FE46EC45 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.7 ms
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
{"actionText":"проверить духовку","dateText":"Через 45 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=94DB0CF2-CAFF-48A4-A237-957B3D4BE93A status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=94DB0CF2-CAFF-48A4-A237-957B3D4BE93A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.8 ms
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
{"actionText":"позвонить маме","dateText":"через десять минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BF6904DB-B269-499F-AE29-E893F5888C96 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=BF6904DB-B269-499F-AE29-E893F5888C96 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.5 ms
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
{"actionText":"проверить почту","dateText":"Через час"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B4E1896E-C7C5-4BC3-89C5-DF8F5C44E118 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=B4E1896E-C7C5-4BC3-89C5-DF8F5C44E118 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.2 ms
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
{"actionText":"надеть штаны","timeText":"в 8 утра","repeatText":"Каждый понедельник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1BCA7E94-75F6-4C6F-A89C-7AC1B3B0E06B status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=1BCA7E94-75F6-4C6F-A89C-7AC1B3B0E06B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.3 ms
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
{"actionText":"поливать цветы","timeText":"в 14:00","repeatText":"Каждый вторник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7CFA416A-0164-43EE-8D46-8A8E0A59C0B4 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=7CFA416A-0164-43EE-8D46-8A8E0A59C0B4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.3 ms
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
{"actionText":"поливать цветы","timeText":"в 20:00","repeatText":"Каждую среду"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BD07D014-2A88-4B44-B458-26E50E8211B3 status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:34Z
json_attempt_id=BD07D014-2A88-4B44-B458-26E50E8211B3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=24.7 ms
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
{"actionText":"поливать цветы","timeText":"в 18:00","repeatText":"Каждый четверг"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=30C83D16-8F86-4F59-A4F6-8D6EF58C143B status=success started=2026-12-03T16:42:34Z finished=2026-12-03T16:42:35Z
json_attempt_id=30C83D16-8F86-4F59-A4F6-8D6EF58C143B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.9 ms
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
{"actionText":"поливать цветы","timeText":"в 20:00","repeatText":"Каждую пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0FD8A5F6-3B45-449A-8B47-124A351B2BA9 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=0FD8A5F6-3B45-449A-8B47-124A351B2BA9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.0 ms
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
{"actionText":"поливать цветы","timeText":"в 09:00","repeatText":"Каждую субботу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=18B0AF57-1B39-4C9C-8A19-97BEF6721557 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=18B0AF57-1B39-4C9C-8A19-97BEF6721557 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.6 ms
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
{"actionText":"позвонить маме","timeText":"в 12:00","repeatText":"Каждое воскресенье"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=31726D40-4591-48BF-8BC6-9E687683A1D2 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=31726D40-4591-48BF-8BC6-9E687683A1D2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=12.0 ms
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
{"actionText":"заниматься спортом","timeText":"в 09:00","repeatText":"Каждый понедельник и пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D200954C-5EEA-451F-830F-0515786C61CA status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=D200954C-5EEA-451F-830F-0515786C61CA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=28.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.5 ms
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
{"actionText":"делать зарядку","timeText":"в 9 утра","repeatText":"Каждый день"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F81DDBC2-08AB-4BE9-B70E-709778943E95 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=F81DDBC2-08AB-4BE9-B70E-709778943E95 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.5 ms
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
{"actionText":"поливать цветы","timeText":"в 09:00","repeatText":"Каждые 3 дня"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=124A74CD-DB6A-4566-9093-7503BD624C20 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=124A74CD-DB6A-4566-9093-7503BD624C20 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.2 ms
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
{"actionText":"проверить отчёт","timeText":"в 15:00","repeatText":"Каждые 2 недели"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E7C08368-4544-40DA-9939-BECE9392E1CB status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=E7C08368-4544-40DA-9939-BECE9392E1CB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.5 ms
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
{"actionText":"оплатить счёт","repeatText":"Пятого числа каждого месяца"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=350C40AF-F905-45D2-9A36-C7C923AC1289 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=350C40AF-F905-45D2-9A36-C7C923AC1289 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.2 ms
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
{"actionText":"проверять прибор","repeatText":"Каждые 2 часа"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2743AC33-4C40-4D0E-902B-D051BE3D0D2A status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=2743AC33-4C40-4D0E-902B-D051BE3D0D2A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.4 ms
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
{"actionText":"проверять прибор","repeatText":"Каждые 5 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0A568E79-A54C-4FD5-A776-B18B44ABEF0E status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=0A568E79-A54C-4FD5-A776-B18B44ABEF0E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.4 ms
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
{"actionText":"купить хлеб","dateText":"Завтра","timeText":"в 10 утра","preferenceText":"без будильника"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7420F700-AD5F-472D-A987-7390608799EA status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=7420F700-AD5F-472D-A987-7390608799EA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=24.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=15.5 ms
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
{"actionText":"проверить духовку","timeText":"В 20:00","preferenceText":"не добавляй в календарь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=30DAEEA9-EA56-4E76-91A5-FF302BFCA843 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=30DAEEA9-EA56-4E76-91A5-FF302BFCA843 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.5 ms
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
{"actionText":"купить хлеб","dateText":"Завтра","preferenceText":"но без будильника"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D5A30F09-64A0-4F35-934D-7C890BFFCB7F status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=D5A30F09-64A0-4F35-934D-7C890BFFCB7F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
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
{"actionText":"купить молока","dateText":"3 декабря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0097AB22-4C28-400F-8B49-555A2B4BB4F1 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=0097AB22-4C28-400F-8B49-555A2B4BB4F1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.0 ms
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
{"actionText":"купить молока","dateText":"3 декабря","preferenceText":"добавь в календарь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2E3C709D-6F9B-4134-9E82-5EA315DACA18 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=2E3C709D-6F9B-4134-9E82-5EA315DACA18 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=24.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=13.1 ms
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
{"actionText":"купить билеты","dateText":"30 февраля"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DACE6EB5-702E-451D-9853-E3F3FB49CA8E status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=DACE6EB5-702E-451D-9853-E3F3FB49CA8E json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.1 ms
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
Error: ContractError(code: "date_invalid", detail: "Invalid relative amount")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"выключить плиту","dateText":"Через ноль минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0212385E-258C-4B5A-BB46-FB5B3A74152C status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=0212385E-258C-4B5A-BB46-FB5B3A74152C json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=20.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.0 ms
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
Error: ContractError(code: "date_invalid", detail: "Invalid recurrence")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"проверять прибор","repeatText":"Каждые 0 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E9CB621F-6F8E-4E0F-B67B-4C9C842834FE status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=E9CB621F-6F8E-4E0F-B67B-4C9C842834FE json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=16.3 ms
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
Error: ContractError(code: "recurrence_unsupported", detail: "Unsupported temporal expression: Каждый второй понедельник")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"проверить отчёт","timeText":"в 10 утра","repeatText":"Каждый второй понедельник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D38F0AC9-787B-4D6F-9598-6F86300DE278 status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=D38F0AC9-787B-4D6F-9598-6F86300DE278 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=27.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.7 ms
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
Error: ContractError(code: "request_incomplete", detail: "Unsupported temporal expression: в 10 или в 12")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"позвонить маме","dateText":"Завтра","timeText":"в 10 или в 12"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0CE9F88C-00A3-4F61-8A61-455DD42D6F73 status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=0CE9F88C-00A3-4F61-8A61-455DD42D6F73 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.9 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.4 ms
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
{"actionText":"купить хлеб","dateText":"Сегодня","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=43B342E9-09EA-47D2-B797-6C8B9D68E202 status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=43B342E9-09EA-47D2-B797-6C8B9D68E202 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.7 ms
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
Error: ContractError(code: "date_invalid", detail: "Invalid clock")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"купить хлеб","dateText":"Завтра","timeText":"в 25:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=362D4108-C84C-4387-9B71-43F7A9A1C3EA status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=362D4108-C84C-4387-9B71-43F7A9A1C3EA json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=24.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=12.6 ms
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
Error: ContractError(code: "parameters_conflict", detail: "Competing date spans")

Differences: none

Original generation (before Swift normalization):
```json
{"actionText":"позвонить Кире","dateText":"завтра в 12:00 через 45 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=19E2FD8B-4C97-4ADF-A6EA-A8FE987000BE status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=19E2FD8B-4C97-4ADF-A6EA-A8FE987000BE json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=24.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=12.8 ms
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
{"actionText":"купить молока","dateText":"30 ноября"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A6022004-6365-4EB3-B1C7-6AE391B7C3DC status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=A6022004-6365-4EB3-B1C7-6AE391B7C3DC json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=21.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.1 ms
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
{"actionText":"купить хлеб","dateText":"14 марта 2027 года","timeText":"в 02:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A93F1A37-56C9-4D9C-A9C6-FB7A318EA783 status=failed started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=A93F1A37-56C9-4D9C-A9C6-FB7A318EA783 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=24.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=11.9 ms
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
{"actionText":"забрать посылку","dateText":"завтра","timeText":"в 18:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0D856F8E-7DE2-4512-A349-F86786B6ABAB status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=0D856F8E-7DE2-4512-A349-F86786B6ABAB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=23.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=11.0 ms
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
{"actionText":"Купить молока","dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DA028582-C345-409C-A49E-299BE019B964 status=success started=2026-12-03T16:42:35Z finished=2026-12-03T16:42:35Z
json_attempt_id=DA028582-C345-409C-A49E-299BE019B964 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=10.8 ms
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
