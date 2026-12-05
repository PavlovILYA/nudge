# LLM Lab 2026-12-03T22-04-55Z-57D6349B

Contract: flat-opt-v3. Fixed contexts; exact final draft comparison.

Correct: 63/67 (94.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 46 |
| SAFE_REJECTION | 17 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 4 |

Native measured attempts (including failures): 67/67. Runtime mean: 24243.2 ms; median: 14339.4 ms; p95 (nearest rank): 72003.4 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 3 | 3 |
| calendar | 3 | 3 |
| clock | 2 | 2 |
| conversational | 1 | 1 |
| day_only | 1 | 1 |
| heldout_ambiguous_day | 1 | 1 |
| heldout_clock_rollover | 1 | 1 |
| heldout_conflicting_preferences | 1 | 1 |
| heldout_conflicting_schedule | 1 | 1 |
| heldout_elapsed | 1 | 1 |
| heldout_elapsed_recurrence | 1 | 1 |
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 0 | 1 |
| heldout_named_day_preference | 1 | 1 |
| heldout_past_clock | 1 | 1 |
| heldout_past_year | 1 | 1 |
| heldout_timed_preferences | 1 | 1 |
| heldout_undated | 1 | 1 |
| heldout_unsupported_recurrence | 0 | 1 |
| heldout_weekday_set | 1 | 1 |
| invalid | 6 | 6 |
| midnight | 2 | 2 |
| preferences | 4 | 5 |
| relative | 3 | 3 |
| repeat | 5 | 6 |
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
| daily_nine | RUNTIME_FAILURE |
| every_three_days | PASS |
| every_two_weeks | PASS |
| monthly_fifth | PASS |
| every_two_hours | PASS |
| every_five_minutes | PASS |
| tomorrow_alarm_off | PASS |
| clock_calendar_off | RUNTIME_FAILURE |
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
| heldout_v01 | PASS |
| heldout_v02 | PASS |
| heldout_v03 | PASS |
| heldout_v04 | PASS |
| heldout_v05 | PASS |
| heldout_v06 | PASS |
| heldout_v07 | RUNTIME_FAILURE |
| heldout_v08 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION |
| heldout_r03 | SAFE_REJECTION |
| heldout_r04 | SAFE_REJECTION |
| heldout_r05 | SAFE_REJECTION |
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | RUNTIME_FAILURE |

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
{"title":"Сходить в магазин"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1D0752BF-DCB1-4B88-82C5-B7F239FC8BFB status=success started=2026-12-03T22:04:56Z finished=2026-12-03T22:05:07Z
json_attempt_id=1D0752BF-DCB1-4B88-82C5-B7F239FC8BFB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11862.0 ms
load=1042.4 ms prefill=5325.3 ms
first_token=7683.8 ms generation=3617.0 ms total_runtime=11218.6 ms
json_decode=7.4 ms validation=165.7 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=189 output_tokens=8
resident_mb=718 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:04:56Z rss_mb=12 footprint_mb=9 available_mb=unavailable | after_weights_load@2026-12-03T22:04:58Z rss_mb=673 footprint_mb=101 available_mb=unavailable | after_context_ready@2026-12-03T22:04:58Z rss_mb=718 footprint_mb=146 available_mb=unavailable | before_prefill@2026-12-03T22:04:58Z rss_mb=718 footprint_mb=146 available_mb=unavailable | after_prefill@2026-12-03T22:05:04Z rss_mb=640 footprint_mb=187 available_mb=unavailable | generation_0@2026-12-03T22:05:04Z rss_mb=640 footprint_mb=187 available_mb=unavailable | after_generation@2026-12-03T22:05:07Z rss_mb=661 footprint_mb=193 available_mb=unavailable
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
attempt_id=EEC077AE-8E83-4927-8043-75A39CDA035A status=success started=2026-12-03T22:05:08Z finished=2026-12-03T22:06:05Z
json_attempt_id=EEC077AE-8E83-4927-8043-75A39CDA035A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=57094.0 ms
load=0.0 ms prefill=43184.9 ms
first_token=44220.0 ms generation=13275.5 ms total_runtime=56631.5 ms
json_decode=44.5 ms validation=357.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=192 output_tokens=11
resident_mb=664 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:05:08Z rss_mb=664 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T22:05:08Z rss_mb=664 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T22:05:08Z rss_mb=672 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T22:05:51Z rss_mb=190 footprint_mb=188 available_mb=unavailable | generation_0@2026-12-03T22:05:51Z rss_mb=190 footprint_mb=188 available_mb=unavailable | after_generation@2026-12-03T22:06:04Z rss_mb=618 footprint_mb=194 available_mb=unavailable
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
attempt_id=E9C2FA18-3964-4DAD-A64A-1EB9AEA4453B status=success started=2026-12-03T22:06:05Z finished=2026-12-03T22:06:32Z
json_attempt_id=E9C2FA18-3964-4DAD-A64A-1EB9AEA4453B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=26920.3 ms
load=0.0 ms prefill=21059.3 ms
first_token=22451.2 ms generation=4059.0 ms total_runtime=26347.8 ms
json_decode=103.9 ms validation=291.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=188 output_tokens=7
resident_mb=626 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:06:05Z rss_mb=621 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T22:06:05Z rss_mb=621 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T22:06:06Z rss_mb=597 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T22:06:27Z rss_mb=527 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T22:06:27Z rss_mb=526 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T22:06:31Z rss_mb=626 footprint_mb=195 available_mb=unavailable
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
{"title":"Купить молока","dayOffset":1,"hour":10,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=786739C9-57CE-4ECF-93C5-A44A1B834A97 status=success started=2026-12-03T22:06:32Z finished=2026-12-03T22:06:43Z
json_attempt_id=786739C9-57CE-4ECF-93C5-A44A1B834A97 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11610.5 ms
load=0.0 ms prefill=4551.4 ms
first_token=4757.5 ms generation=6679.6 ms total_runtime=11355.5 ms
json_decode=0.3 ms validation=109.3 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=25
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:06:32Z rss_mb=629 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T22:06:32Z rss_mb=629 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T22:06:32Z rss_mb=637 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T22:06:36Z rss_mb=650 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T22:06:36Z rss_mb=650 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T22:06:43Z rss_mb=668 footprint_mb=196 available_mb=unavailable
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
{"title":"Купить хлеб","dayOffset":1,"hour":10,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4D0CE5A1-540E-4026-B596-16F97082336F status=success started=2026-12-03T22:06:43Z finished=2026-12-03T22:07:30Z
json_attempt_id=4D0CE5A1-540E-4026-B596-16F97082336F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=46452.9 ms
load=0.0 ms prefill=4455.2 ms
first_token=4629.3 ms generation=41159.4 ms total_runtime=45825.6 ms
json_decode=169.8 ms validation=387.1 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=196 output_tokens=25
resident_mb=659 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:06:43Z rss_mb=659 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T22:06:43Z rss_mb=659 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T22:06:43Z rss_mb=657 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T22:06:48Z rss_mb=634 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T22:06:48Z rss_mb=634 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T22:07:29Z rss_mb=618 footprint_mb=197 available_mb=unavailable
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
{"title":"Позвонить Кире","dayOffset":1,"hour":12,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A3B73ED8-404B-4B1E-80DB-B551A9C13485 status=success started=2026-12-03T22:07:30Z finished=2026-12-03T22:07:44Z
json_attempt_id=A3B73ED8-404B-4B1E-80DB-B551A9C13485 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=14539.9 ms
load=0.0 ms prefill=6295.7 ms
first_token=6490.5 ms generation=7941.1 ms total_runtime=14339.4 ms
json_decode=0.4 ms validation=128.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=203 output_tokens=29
resident_mb=667 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:07:30Z rss_mb=622 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T22:07:30Z rss_mb=622 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T22:07:30Z rss_mb=630 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T22:07:36Z rss_mb=650 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T22:07:36Z rss_mb=650 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T22:07:44Z rss_mb=667 footprint_mb=200 available_mb=unavailable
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
{"title":"Позвонить Кире","dayOffset":1,"hour":12,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=58C15C08-4016-4A43-B841-2B7579A07AB7 status=success started=2026-12-03T22:07:44Z finished=2026-12-03T22:08:02Z
json_attempt_id=58C15C08-4016-4A43-B841-2B7579A07AB7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=17999.3 ms
load=0.0 ms prefill=5260.8 ms
first_token=5360.3 ms generation=12448.0 ms total_runtime=17767.4 ms
json_decode=25.6 ms validation=140.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=203 output_tokens=29
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:07:44Z rss_mb=669 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T22:07:44Z rss_mb=669 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T22:07:44Z rss_mb=669 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T22:07:50Z rss_mb=652 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T22:07:50Z rss_mb=652 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T22:08:02Z rss_mb=623 footprint_mb=201 available_mb=unavailable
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
attempt_id=DF41875E-2067-4B5B-BBA7-6064123544D1 status=success started=2026-12-03T22:08:03Z finished=2026-12-03T22:08:45Z
json_attempt_id=DF41875E-2067-4B5B-BBA7-6064123544D1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=42205.4 ms
load=0.0 ms prefill=25697.3 ms
first_token=26566.0 ms generation=14891.9 ms total_runtime=41067.2 ms
json_decode=15.5 ms validation=991.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=200 output_tokens=28
resident_mb=622 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:08:03Z rss_mb=621 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T22:08:03Z rss_mb=622 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T22:08:03Z rss_mb=604 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T22:08:29Z rss_mb=580 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T22:08:29Z rss_mb=580 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T22:08:44Z rss_mb=619 footprint_mb=203 available_mb=unavailable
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
attempt_id=76686173-8296-4456-84BC-F34C343F384F status=success started=2026-12-03T22:08:45Z finished=2026-12-03T22:09:40Z
json_attempt_id=76686173-8296-4456-84BC-F34C343F384F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=55552.2 ms
load=0.0 ms prefill=30680.0 ms
first_token=30998.6 ms generation=24159.9 ms total_runtime=55058.2 ms
json_decode=74.0 ms validation=261.2 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=23
resident_mb=619 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:08:45Z rss_mb=584 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T22:08:45Z rss_mb=585 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T22:08:45Z rss_mb=594 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T22:09:16Z rss_mb=215 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T22:09:16Z rss_mb=215 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T22:09:40Z rss_mb=619 footprint_mb=205 available_mb=unavailable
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
{"title":"Забрать посылку","dayOffset":2,"hour":18,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=529FC1A6-1A9B-4DDA-BF7B-1130E0E90EBB status=success started=2026-12-03T22:09:40Z finished=2026-12-03T22:09:57Z
json_attempt_id=529FC1A6-1A9B-4DDA-BF7B-1130E0E90EBB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=16380.6 ms
load=0.0 ms prefill=5558.5 ms
first_token=6346.9 ms generation=10006.0 ms total_runtime=16033.5 ms
json_decode=1.0 ms validation=238.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=26
resident_mb=634 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:09:40Z rss_mb=593 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T22:09:40Z rss_mb=593 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T22:09:41Z rss_mb=600 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T22:09:46Z rss_mb=634 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T22:09:46Z rss_mb=634 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T22:09:56Z rss_mb=625 footprint_mb=208 available_mb=unavailable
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
{"title":"Позвонить маме","dayOffset":0,"hour":18,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=00563D72-B123-4312-97D0-5A66274A4C2F status=success started=2026-12-03T22:09:57Z finished=2026-12-03T22:10:11Z
json_attempt_id=00563D72-B123-4312-97D0-5A66274A4C2F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=14302.4 ms
load=0.0 ms prefill=6531.5 ms
first_token=6905.8 ms generation=7257.5 ms total_runtime=14136.2 ms
json_decode=1.3 ms validation=110.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=200 output_tokens=28
resident_mb=633 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:09:57Z rss_mb=611 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T22:09:57Z rss_mb=611 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T22:09:57Z rss_mb=616 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T22:10:04Z rss_mb=633 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T22:10:04Z rss_mb=633 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T22:10:11Z rss_mb=623 footprint_mb=208 available_mb=unavailable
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
{"title":"Будильник","hour":20,"minute":0,"alarm":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DD30B7DB-4BAB-4118-83D7-82A63DC2FC39 status=success started=2026-12-03T22:10:11Z finished=2026-12-03T22:10:59Z
json_attempt_id=DD30B7DB-4BAB-4118-83D7-82A63DC2FC39 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=47611.8 ms
load=0.0 ms prefill=5725.9 ms
first_token=6498.8 ms generation=40373.8 ms total_runtime=46861.7 ms
json_decode=28.3 ms validation=284.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=195 output_tokens=21
resident_mb=635 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:10:11Z rss_mb=606 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T22:10:11Z rss_mb=606 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T22:10:12Z rss_mb=604 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T22:10:18Z rss_mb=635 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T22:10:18Z rss_mb=635 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T22:10:58Z rss_mb=619 footprint_mb=213 available_mb=unavailable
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
{"title":"Позвонить маме","hour":8,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F2906ED3-AB01-4F87-976D-A0636BDAFDD4 status=success started=2026-12-03T22:10:59Z finished=2026-12-03T22:11:08Z
json_attempt_id=F2906ED3-AB01-4F87-976D-A0636BDAFDD4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9742.3 ms
load=0.0 ms prefill=4599.0 ms
first_token=4872.8 ms generation=4807.2 ms total_runtime=9560.8 ms
json_decode=2.3 ms validation=121.3 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=195 output_tokens=19
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:10:59Z rss_mb=623 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T22:10:59Z rss_mb=623 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T22:10:59Z rss_mb=631 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T22:11:04Z rss_mb=637 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T22:11:04Z rss_mb=637 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T22:11:08Z rss_mb=669 footprint_mb=211 available_mb=unavailable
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
attempt_id=B7B2D12B-311A-4B2E-A8EB-30C53AF5C8A7 status=success started=2026-12-03T22:11:09Z finished=2026-12-03T22:11:18Z
json_attempt_id=B7B2D12B-311A-4B2E-A8EB-30C53AF5C8A7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9265.7 ms
load=0.0 ms prefill=5355.2 ms
first_token=5453.2 ms generation=3558.2 ms total_runtime=8929.7 ms
json_decode=0.2 ms validation=273.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=15
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:11:09Z rss_mb=670 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T22:11:09Z rss_mb=670 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T22:11:09Z rss_mb=670 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T22:11:14Z rss_mb=636 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T22:11:14Z rss_mb=636 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T22:11:18Z rss_mb=668 footprint_mb=213 available_mb=unavailable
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
{"title":"Проверить прибор","dayOffset":1,"hour":0,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=90A50450-C00B-4F9A-8738-71DBDF5D2604 status=success started=2026-12-03T22:11:18Z finished=2026-12-03T22:12:16Z
json_attempt_id=90A50450-C00B-4F9A-8738-71DBDF5D2604 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=58336.2 ms
load=0.0 ms prefill=49434.2 ms
first_token=50160.9 ms generation=7556.1 ms total_runtime=57477.7 ms
json_decode=29.2 ms validation=356.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=22
resident_mb=657 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:11:18Z rss_mb=622 footprint_mb=214 available_mb=unavailable | after_context_ready@2026-12-03T22:11:18Z rss_mb=622 footprint_mb=214 available_mb=unavailable | before_prefill@2026-12-03T22:11:19Z rss_mb=598 footprint_mb=214 available_mb=unavailable | after_prefill@2026-12-03T22:12:08Z rss_mb=589 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T22:12:08Z rss_mb=589 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T22:12:16Z rss_mb=657 footprint_mb=214 available_mb=unavailable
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
attempt_id=03787141-1E5F-433D-9077-119557D2F532 status=success started=2026-12-03T22:12:16Z finished=2026-12-03T22:12:27Z
json_attempt_id=03787141-1E5F-433D-9077-119557D2F532 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11212.2 ms
load=0.0 ms prefill=6379.3 ms
first_token=6643.5 ms generation=4493.2 ms total_runtime=11011.8 ms
json_decode=0.4 ms validation=113.1 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=189 output_tokens=15
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:12:16Z rss_mb=631 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T22:12:16Z rss_mb=631 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T22:12:16Z rss_mb=637 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T22:12:23Z rss_mb=623 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T22:12:23Z rss_mb=623 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T22:12:27Z rss_mb=668 footprint_mb=215 available_mb=unavailable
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
attempt_id=95799ED0-B4DB-4ECD-A87D-A3F1FFD40175 status=success started=2026-12-03T22:12:28Z finished=2026-12-03T22:13:02Z
json_attempt_id=95799ED0-B4DB-4ECD-A87D-A3F1FFD40175 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=34357.6 ms
load=0.0 ms prefill=5421.8 ms
first_token=5581.0 ms generation=28342.7 ms total_runtime=33961.3 ms
json_decode=31.0 ms validation=288.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=26
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:12:28Z rss_mb=669 footprint_mb=216 available_mb=unavailable | after_context_ready@2026-12-03T22:12:28Z rss_mb=669 footprint_mb=216 available_mb=unavailable | before_prefill@2026-12-03T22:12:28Z rss_mb=670 footprint_mb=216 available_mb=unavailable | after_prefill@2026-12-03T22:12:33Z rss_mb=635 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T22:12:33Z rss_mb=635 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T22:13:02Z rss_mb=620 footprint_mb=216 available_mb=unavailable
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
attempt_id=1B328143-EBB7-408D-8E8B-B3691BAE6730 status=success started=2026-12-03T22:13:02Z finished=2026-12-03T22:13:12Z
json_attempt_id=1B328143-EBB7-408D-8E8B-B3691BAE6730 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9589.4 ms
load=0.0 ms prefill=4664.4 ms
first_token=4837.5 ms generation=4608.0 ms total_runtime=9376.6 ms
json_decode=0.8 ms validation=124.1 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=14
resident_mb=651 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:13:02Z rss_mb=624 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T22:13:02Z rss_mb=624 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T22:13:02Z rss_mb=632 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T22:13:07Z rss_mb=651 footprint_mb=215 available_mb=unavailable | generation_0@2026-12-03T22:13:07Z rss_mb=651 footprint_mb=215 available_mb=unavailable | after_generation@2026-12-03T22:13:11Z rss_mb=627 footprint_mb=218 available_mb=unavailable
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
attempt_id=ECC037C5-A461-413B-801A-2072D1602148 status=success started=2026-12-03T22:13:12Z finished=2026-12-03T22:13:21Z
json_attempt_id=ECC037C5-A461-413B-801A-2072D1602148 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9395.8 ms
load=0.0 ms prefill=4384.9 ms
first_token=4636.5 ms generation=4725.8 ms total_runtime=9199.4 ms
json_decode=1.0 ms validation=136.9 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=17
resident_mb=644 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:13:12Z rss_mb=629 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T22:13:12Z rss_mb=630 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T22:13:12Z rss_mb=638 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T22:13:16Z rss_mb=644 footprint_mb=216 available_mb=unavailable | generation_0@2026-12-03T22:13:16Z rss_mb=644 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T22:13:21Z rss_mb=627 footprint_mb=219 available_mb=unavailable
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
attempt_id=8936D32E-15E5-48EA-8A5E-8E3F247F8622 status=success started=2026-12-03T22:13:21Z finished=2026-12-03T22:13:29Z
json_attempt_id=8936D32E-15E5-48EA-8A5E-8E3F247F8622 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=7667.9 ms
load=0.0 ms prefill=4200.3 ms
first_token=4400.9 ms generation=3172.2 ms total_runtime=7493.5 ms
json_decode=0.3 ms validation=109.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=190 output_tokens=13
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:13:21Z rss_mb=629 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T22:13:21Z rss_mb=629 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T22:13:21Z rss_mb=637 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T22:13:25Z rss_mb=652 footprint_mb=216 available_mb=unavailable | generation_0@2026-12-03T22:13:25Z rss_mb=652 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T22:13:29Z rss_mb=669 footprint_mb=220 available_mb=unavailable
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
{"title":"Надеть штаны","hour":8,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[2]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C5B9DA39-73B9-486B-B26F-8A6845014BAB status=success started=2026-12-03T22:13:29Z finished=2026-12-03T22:13:43Z
json_attempt_id=C5B9DA39-73B9-486B-B26F-8A6845014BAB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=13867.1 ms
load=0.0 ms prefill=5194.0 ms
first_token=5356.8 ms generation=8059.4 ms total_runtime=13579.1 ms
json_decode=0.7 ms validation=102.3 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=32
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:13:29Z rss_mb=668 footprint_mb=220 available_mb=unavailable | after_context_ready@2026-12-03T22:13:29Z rss_mb=668 footprint_mb=220 available_mb=unavailable | before_prefill@2026-12-03T22:13:29Z rss_mb=669 footprint_mb=220 available_mb=unavailable | after_prefill@2026-12-03T22:13:34Z rss_mb=627 footprint_mb=218 available_mb=unavailable | generation_0@2026-12-03T22:13:34Z rss_mb=627 footprint_mb=218 available_mb=unavailable | after_generation@2026-12-03T22:13:42Z rss_mb=649 footprint_mb=221 available_mb=unavailable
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
{"title":"Поливать цветы","hour":14,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[3]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F0B7F39A-4B64-4A9C-A68E-82DAE1A87AB5 status=success started=2026-12-03T22:13:43Z finished=2026-12-03T22:13:56Z
json_attempt_id=F0B7F39A-4B64-4A9C-A68E-82DAE1A87AB5 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=13504.1 ms
load=0.0 ms prefill=5184.0 ms
first_token=5334.2 ms generation=8101.9 ms total_runtime=13364.6 ms
json_decode=1.2 ms validation=91.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=199 output_tokens=33
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:13:43Z rss_mb=652 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T22:13:43Z rss_mb=652 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T22:13:43Z rss_mb=660 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T22:13:48Z rss_mb=657 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T22:13:48Z rss_mb=657 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T22:13:56Z rss_mb=668 footprint_mb=222 available_mb=unavailable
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
{"title":"Поливать цветы","hour":20,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[4]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FF307922-1A9A-4B82-9B60-8E88A7A30BD6 status=success started=2026-12-03T22:13:56Z finished=2026-12-03T22:14:12Z
json_attempt_id=FF307922-1A9A-4B82-9B60-8E88A7A30BD6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=15767.2 ms
load=0.0 ms prefill=5003.1 ms
first_token=5410.1 ms generation=10531.0 ms total_runtime=15623.6 ms
json_decode=0.8 ms validation=93.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=33
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:13:56Z rss_mb=669 footprint_mb=223 available_mb=unavailable | after_context_ready@2026-12-03T22:13:56Z rss_mb=669 footprint_mb=223 available_mb=unavailable | before_prefill@2026-12-03T22:13:56Z rss_mb=669 footprint_mb=223 available_mb=unavailable | after_prefill@2026-12-03T22:14:01Z rss_mb=636 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-03T22:14:01Z rss_mb=636 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-03T22:14:12Z rss_mb=623 footprint_mb=224 available_mb=unavailable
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
{"title":"Поливать цветы","hour":18,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[5]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D8AF4916-FE19-418C-9860-890451EDD57C status=success started=2026-12-03T22:14:12Z finished=2026-12-03T22:14:27Z
json_attempt_id=D8AF4916-FE19-418C-9860-890451EDD57C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=15298.7 ms
load=0.0 ms prefill=5364.1 ms
first_token=5618.2 ms generation=9720.2 ms total_runtime=15156.2 ms
json_decode=1.0 ms validation=85.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=199 output_tokens=33
resident_mb=631 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:14:12Z rss_mb=626 footprint_mb=225 available_mb=unavailable | after_context_ready@2026-12-03T22:14:12Z rss_mb=626 footprint_mb=225 available_mb=unavailable | before_prefill@2026-12-03T22:14:12Z rss_mb=634 footprint_mb=225 available_mb=unavailable | after_prefill@2026-12-03T22:14:17Z rss_mb=624 footprint_mb=222 available_mb=unavailable | generation_0@2026-12-03T22:14:17Z rss_mb=624 footprint_mb=222 available_mb=unavailable | after_generation@2026-12-03T22:14:27Z rss_mb=631 footprint_mb=225 available_mb=unavailable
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
{"title":"Поливать цветы","hour":20,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[6]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=282C7B26-25AE-4E09-BA72-EB9ADA504F18 status=success started=2026-12-03T22:14:27Z finished=2026-12-03T22:14:40Z
json_attempt_id=282C7B26-25AE-4E09-BA72-EB9ADA504F18 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=12711.7 ms
load=0.0 ms prefill=4910.5 ms
first_token=5039.1 ms generation=7595.0 ms total_runtime=12562.7 ms
json_decode=0.5 ms validation=93.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=33
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:14:27Z rss_mb=635 footprint_mb=227 available_mb=unavailable | after_context_ready@2026-12-03T22:14:27Z rss_mb=635 footprint_mb=227 available_mb=unavailable | before_prefill@2026-12-03T22:14:27Z rss_mb=643 footprint_mb=227 available_mb=unavailable | after_prefill@2026-12-03T22:14:32Z rss_mb=653 footprint_mb=224 available_mb=unavailable | generation_0@2026-12-03T22:14:32Z rss_mb=653 footprint_mb=224 available_mb=unavailable | after_generation@2026-12-03T22:14:40Z rss_mb=670 footprint_mb=227 available_mb=unavailable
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
{"title":"Поливать цветы","hour":9,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[7]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5F2074B2-7989-4047-836D-B6019646C926 status=success started=2026-12-03T22:14:40Z finished=2026-12-03T22:14:53Z
json_attempt_id=5F2074B2-7989-4047-836D-B6019646C926 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=12950.8 ms
load=0.0 ms prefill=4493.8 ms
first_token=4692.5 ms generation=8238.5 ms total_runtime=12781.8 ms
json_decode=1.7 ms validation=106.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=32
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:14:40Z rss_mb=671 footprint_mb=228 available_mb=unavailable | after_context_ready@2026-12-03T22:14:40Z rss_mb=671 footprint_mb=228 available_mb=unavailable | before_prefill@2026-12-03T22:14:40Z rss_mb=670 footprint_mb=228 available_mb=unavailable | after_prefill@2026-12-03T22:14:44Z rss_mb=611 footprint_mb=225 available_mb=unavailable | generation_0@2026-12-03T22:14:44Z rss_mb=611 footprint_mb=225 available_mb=unavailable | after_generation@2026-12-03T22:14:53Z rss_mb=660 footprint_mb=229 available_mb=unavailable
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
{"title":"Позвонить маме","hour":12,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[1]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=304EE22F-260C-4AB8-BE27-59293D9BDEBD status=success started=2026-12-03T22:14:53Z finished=2026-12-03T22:15:44Z
json_attempt_id=304EE22F-260C-4AB8-BE27-59293D9BDEBD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=50891.4 ms
load=0.0 ms prefill=4644.8 ms
first_token=4830.8 ms generation=45828.8 ms total_runtime=50601.6 ms
json_decode=27.5 ms validation=191.1 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=36
resident_mb=662 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:14:53Z rss_mb=662 footprint_mb=230 available_mb=unavailable | after_context_ready@2026-12-03T22:14:53Z rss_mb=662 footprint_mb=230 available_mb=unavailable | before_prefill@2026-12-03T22:14:53Z rss_mb=671 footprint_mb=230 available_mb=unavailable | after_prefill@2026-12-03T22:14:58Z rss_mb=639 footprint_mb=227 available_mb=unavailable | generation_0@2026-12-03T22:14:58Z rss_mb=639 footprint_mb=227 available_mb=unavailable | after_generation@2026-12-03T22:15:44Z rss_mb=620 footprint_mb=230 available_mb=unavailable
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
{"title":"Заниматься спортом","hour":9,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[2,6]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6759FB7B-236C-4D5C-931F-5F6F58506DEC status=success started=2026-12-03T22:15:44Z finished=2026-12-03T22:15:59Z
json_attempt_id=6759FB7B-236C-4D5C-931F-5F6F58506DEC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=15433.9 ms
load=0.0 ms prefill=5594.3 ms
first_token=5788.1 ms generation=9393.8 ms total_runtime=15233.2 ms
json_decode=0.9 ms validation=124.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=200 output_tokens=35
resident_mb=661 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:15:44Z rss_mb=625 footprint_mb=232 available_mb=unavailable | after_context_ready@2026-12-03T22:15:44Z rss_mb=625 footprint_mb=232 available_mb=unavailable | before_prefill@2026-12-03T22:15:44Z rss_mb=634 footprint_mb=232 available_mb=unavailable | after_prefill@2026-12-03T22:15:50Z rss_mb=661 footprint_mb=229 available_mb=unavailable | generation_0@2026-12-03T22:15:50Z rss_mb=661 footprint_mb=229 available_mb=unavailable | after_generation@2026-12-03T22:15:59Z rss_mb=624 footprint_mb=232 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## daily_nine: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{"title":"Делать зарядку","hour":9,"minute":0,"repeatUnit
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=24D7EC6C-A601-45D2-8DCA-2366A227F2B5 status=failed started=2026-12-03T22:15:59Z finished=2026-12-03T22:17:14Z
json_attempt_id=24D7EC6C-A601-45D2-8DCA-2366A227F2B5 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=75141.9 ms
load=0.0 ms prefill=4901.5 ms
first_token=5099.7 ms generation=63380.8 ms total_runtime=75065.0 ms
json_decode=unavailable validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=196 output_tokens=19
resident_mb=644 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:15:59Z rss_mb=616 footprint_mb=233 available_mb=unavailable | after_context_ready@2026-12-03T22:15:59Z rss_mb=616 footprint_mb=233 available_mb=unavailable | before_prefill@2026-12-03T22:15:59Z rss_mb=624 footprint_mb=233 available_mb=unavailable | after_prefill@2026-12-03T22:16:04Z rss_mb=644 footprint_mb=231 available_mb=unavailable | generation_0@2026-12-03T22:16:04Z rss_mb=644 footprint_mb=231 available_mb=unavailable | failed_native_operation@2026-12-03T22:17:08Z rss_mb=390 footprint_mb=234 available_mb=unavailable | after_unload@2026-12-03T22:17:14Z rss_mb=59 footprint_mb=96 available_mb=unavailable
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
{"title":"Поливать цветы","hour":9,"minute":0,"repeatUnit":"days","interval":3}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A1BB1D97-F3AD-4F24-A7BE-0544E1751EBC status=success started=2026-12-03T22:17:14Z finished=2026-12-03T22:17:34Z
json_attempt_id=A1BB1D97-F3AD-4F24-A7BE-0544E1751EBC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=19720.1 ms
load=3650.2 ms prefill=8012.4 ms
first_token=11930.1 ms generation=7610.3 ms total_runtime=19387.1 ms
json_decode=49.6 ms validation=131.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=201 output_tokens=25
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:17:15Z rss_mb=63 footprint_mb=96 available_mb=unavailable | after_weights_load@2026-12-03T22:17:18Z rss_mb=591 footprint_mb=127 available_mb=unavailable | after_context_ready@2026-12-03T22:17:18Z rss_mb=643 footprint_mb=179 available_mb=unavailable | before_prefill@2026-12-03T22:17:18Z rss_mb=647 footprint_mb=179 available_mb=unavailable | after_prefill@2026-12-03T22:17:26Z rss_mb=658 footprint_mb=229 available_mb=unavailable | generation_0@2026-12-03T22:17:26Z rss_mb=658 footprint_mb=229 available_mb=unavailable | after_generation@2026-12-03T22:17:34Z rss_mb=669 footprint_mb=236 available_mb=unavailable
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
{"title":"Проверить отчёт","hour":15,"minute":0,"repeatUnit":"weeks","interval":2}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2A327F5E-9A9E-4169-B63A-B002CDA73A2D status=success started=2026-12-03T22:17:34Z finished=2026-12-03T22:17:46Z
json_attempt_id=2A327F5E-9A9E-4169-B63A-B002CDA73A2D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=12181.2 ms
load=0.0 ms prefill=5168.0 ms
first_token=5282.8 ms generation=6790.9 ms total_runtime=11993.5 ms
json_decode=0.3 ms validation=116.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=201 output_tokens=26
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:17:34Z rss_mb=672 footprint_mb=237 available_mb=unavailable | after_context_ready@2026-12-03T22:17:34Z rss_mb=672 footprint_mb=237 available_mb=unavailable | before_prefill@2026-12-03T22:17:34Z rss_mb=674 footprint_mb=237 available_mb=unavailable | after_prefill@2026-12-03T22:17:39Z rss_mb=639 footprint_mb=235 available_mb=unavailable | generation_0@2026-12-03T22:17:39Z rss_mb=639 footprint_mb=235 available_mb=unavailable | after_generation@2026-12-03T22:17:46Z rss_mb=670 footprint_mb=238 available_mb=unavailable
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
attempt_id=8B025CC8-AD6B-4380-8DB3-A7254F3EDFC5 status=success started=2026-12-03T22:17:46Z finished=2026-12-03T22:18:31Z
json_attempt_id=8B025CC8-AD6B-4380-8DB3-A7254F3EDFC5 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=44688.3 ms
load=0.0 ms prefill=5625.0 ms
first_token=5796.1 ms generation=38658.7 ms total_runtime=44385.9 ms
json_decode=7.8 ms validation=191.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=23
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:17:46Z rss_mb=671 footprint_mb=239 available_mb=unavailable | after_context_ready@2026-12-03T22:17:46Z rss_mb=671 footprint_mb=239 available_mb=unavailable | before_prefill@2026-12-03T22:17:46Z rss_mb=672 footprint_mb=239 available_mb=unavailable | after_prefill@2026-12-03T22:17:52Z rss_mb=629 footprint_mb=236 available_mb=unavailable | generation_0@2026-12-03T22:17:52Z rss_mb=629 footprint_mb=236 available_mb=unavailable | after_generation@2026-12-03T22:18:31Z rss_mb=603 footprint_mb=239 available_mb=unavailable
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
attempt_id=8472619D-C8F6-4622-8010-5757C1610C5D status=success started=2026-12-03T22:18:31Z finished=2026-12-03T22:18:40Z
json_attempt_id=8472619D-C8F6-4622-8010-5757C1610C5D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9150.2 ms
load=0.0 ms prefill=4702.0 ms
first_token=4899.6 ms generation=4090.4 ms total_runtime=8903.0 ms
json_decode=19.3 ms validation=162.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=17
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:18:31Z rss_mb=595 footprint_mb=240 available_mb=unavailable | after_context_ready@2026-12-03T22:18:31Z rss_mb=595 footprint_mb=240 available_mb=unavailable | before_prefill@2026-12-03T22:18:31Z rss_mb=603 footprint_mb=240 available_mb=unavailable | after_prefill@2026-12-03T22:18:36Z rss_mb=638 footprint_mb=237 available_mb=unavailable | generation_0@2026-12-03T22:18:36Z rss_mb=638 footprint_mb=237 available_mb=unavailable | after_generation@2026-12-03T22:18:40Z rss_mb=668 footprint_mb=240 available_mb=unavailable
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
attempt_id=DE73F5A0-E912-480A-8C60-42426BEA3CCC status=success started=2026-12-03T22:18:40Z finished=2026-12-03T22:18:50Z
json_attempt_id=DE73F5A0-E912-480A-8C60-42426BEA3CCC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9215.7 ms
load=0.0 ms prefill=4179.5 ms
first_token=4291.3 ms generation=4788.2 ms total_runtime=9003.3 ms
json_decode=1.1 ms validation=111.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=17
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:18:41Z rss_mb=669 footprint_mb=240 available_mb=unavailable | after_context_ready@2026-12-03T22:18:41Z rss_mb=669 footprint_mb=240 available_mb=unavailable | before_prefill@2026-12-03T22:18:41Z rss_mb=669 footprint_mb=240 available_mb=unavailable | after_prefill@2026-12-03T22:18:45Z rss_mb=612 footprint_mb=238 available_mb=unavailable | generation_0@2026-12-03T22:18:45Z rss_mb=612 footprint_mb=238 available_mb=unavailable | after_generation@2026-12-03T22:18:50Z rss_mb=659 footprint_mb=241 available_mb=unavailable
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
{"title":"Купить хлеб","dayOffset":1,"hour":10,"minute":0,"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=EFF1F685-23E6-48AD-A1B7-26A780A47C75 status=success started=2026-12-03T22:18:50Z finished=2026-12-03T22:19:09Z
json_attempt_id=EFF1F685-23E6-48AD-A1B7-26A780A47C75 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=18938.8 ms
load=0.0 ms prefill=4879.1 ms
first_token=5053.4 ms generation=13258.1 ms total_runtime=18276.7 ms
json_decode=13.2 ms validation=563.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=199 output_tokens=29
resident_mb=661 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:18:50Z rss_mb=661 footprint_mb=241 available_mb=unavailable | after_context_ready@2026-12-03T22:18:50Z rss_mb=661 footprint_mb=241 available_mb=unavailable | before_prefill@2026-12-03T22:18:50Z rss_mb=670 footprint_mb=241 available_mb=unavailable | after_prefill@2026-12-03T22:18:55Z rss_mb=660 footprint_mb=238 available_mb=unavailable | generation_0@2026-12-03T22:18:55Z rss_mb=660 footprint_mb=238 available_mb=unavailable | after_generation@2026-12-03T22:19:08Z rss_mb=625 footprint_mb=241 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_calendar_off: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=77F97C25-A6B1-442E-B34B-28EF64615D10 status=failed started=2026-12-03T22:19:09Z finished=2026-12-03T22:20:57Z
json_attempt_id=77F97C25-A6B1-442E-B34B-28EF64615D10 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=108741.9 ms
load=0.0 ms prefill=93759.1 ms
first_token=unavailable generation=unavailable total_runtime=108609.5 ms
json_decode=unavailable validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=206 output_tokens=0
resident_mb=629 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:19:09Z rss_mb=629 footprint_mb=242 available_mb=unavailable | after_context_ready@2026-12-03T22:19:09Z rss_mb=629 footprint_mb=242 available_mb=unavailable | before_prefill@2026-12-03T22:19:10Z rss_mb=613 footprint_mb=242 available_mb=unavailable | failed_native_operation@2026-12-03T22:20:44Z rss_mb=195 footprint_mb=241 available_mb=unavailable | after_unload@2026-12-03T22:20:57Z rss_mb=23 footprint_mb=108 available_mb=unavailable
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
attempt_id=A8614AD7-D28C-4642-B2EE-6007BBF1A23B status=success started=2026-12-03T22:20:58Z finished=2026-12-03T22:21:49Z
json_attempt_id=A8614AD7-D28C-4642-B2EE-6007BBF1A23B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=50903.7 ms
load=16893.5 ms prefill=19390.2 ms
first_token=36918.7 ms generation=10105.0 ms total_runtime=47123.6 ms
json_decode=734.6 ms validation=2360.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=196 output_tokens=18
resident_mb=596 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:20:58Z rss_mb=29 footprint_mb=108 available_mb=unavailable | after_weights_load@2026-12-03T22:21:14Z rss_mb=337 footprint_mb=154 available_mb=unavailable | after_context_ready@2026-12-03T22:21:15Z rss_mb=396 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T22:21:15Z rss_mb=404 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T22:21:35Z rss_mb=528 footprint_mb=238 available_mb=unavailable | generation_0@2026-12-03T22:21:35Z rss_mb=529 footprint_mb=238 available_mb=unavailable | after_generation@2026-12-03T22:21:45Z rss_mb=597 footprint_mb=245 available_mb=unavailable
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
attempt_id=EED9E34F-E801-47A4-9EC7-B04F86416F4A status=success started=2026-12-03T22:21:49Z finished=2026-12-03T22:22:11Z
json_attempt_id=EED9E34F-E801-47A4-9EC7-B04F86416F4A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=22508.0 ms
load=0.0 ms prefill=16263.3 ms
first_token=16634.3 ms generation=5734.9 ms total_runtime=22197.8 ms
json_decode=3.0 ms validation=133.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=189 output_tokens=15
resident_mb=635 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:21:49Z rss_mb=456 footprint_mb=246 available_mb=unavailable | after_context_ready@2026-12-03T22:21:49Z rss_mb=456 footprint_mb=246 available_mb=unavailable | before_prefill@2026-12-03T22:21:49Z rss_mb=494 footprint_mb=246 available_mb=unavailable | after_prefill@2026-12-03T22:22:05Z rss_mb=591 footprint_mb=243 available_mb=unavailable | generation_0@2026-12-03T22:22:05Z rss_mb=591 footprint_mb=243 available_mb=unavailable | after_generation@2026-12-03T22:22:11Z rss_mb=635 footprint_mb=245 available_mb=unavailable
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
attempt_id=2FB36FF6-E8B9-44C9-A68E-4A1637BCBAE3 status=success started=2026-12-03T22:22:12Z finished=2026-12-03T22:22:26Z
json_attempt_id=2FB36FF6-E8B9-44C9-A68E-4A1637BCBAE3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=14235.5 ms
load=0.0 ms prefill=7855.4 ms
first_token=8768.8 ms generation=5695.5 ms total_runtime=14061.4 ms
json_decode=1.3 ms validation=104.2 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=19
resident_mb=658 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:22:12Z rss_mb=637 footprint_mb=246 available_mb=unavailable | after_context_ready@2026-12-03T22:22:12Z rss_mb=637 footprint_mb=246 available_mb=unavailable | before_prefill@2026-12-03T22:22:12Z rss_mb=646 footprint_mb=246 available_mb=unavailable | after_prefill@2026-12-03T22:22:20Z rss_mb=592 footprint_mb=245 available_mb=unavailable | generation_0@2026-12-03T22:22:20Z rss_mb=592 footprint_mb=245 available_mb=unavailable | after_generation@2026-12-03T22:22:26Z rss_mb=658 footprint_mb=245 available_mb=unavailable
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
{"title":"Купить билеты","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C4819003-430A-489E-8E1D-3B2CB5ED7DB6 status=failed started=2026-12-03T22:22:26Z finished=2026-12-03T22:22:36Z
json_attempt_id=C4819003-430A-489E-8E1D-3B2CB5ED7DB6 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9957.4 ms
load=0.0 ms prefill=4948.0 ms
first_token=5347.4 ms generation=4741.0 ms total_runtime=9767.0 ms
json_decode=1.2 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=190 output_tokens=17
resident_mb=661 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:22:26Z rss_mb=661 footprint_mb=245 available_mb=unavailable | after_context_ready@2026-12-03T22:22:26Z rss_mb=661 footprint_mb=245 available_mb=unavailable | before_prefill@2026-12-03T22:22:26Z rss_mb=669 footprint_mb=245 available_mb=unavailable | after_prefill@2026-12-03T22:22:31Z rss_mb=647 footprint_mb=243 available_mb=unavailable | generation_0@2026-12-03T22:22:31Z rss_mb=647 footprint_mb=243 available_mb=unavailable | after_generation@2026-12-03T22:22:36Z rss_mb=641 footprint_mb=246 available_mb=unavailable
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
{"title":"Выключить плиту","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A80FD885-57F7-441D-AEFC-87A33A0EBC76 status=failed started=2026-12-03T22:22:36Z finished=2026-12-03T22:22:47Z
json_attempt_id=A80FD885-57F7-441D-AEFC-87A33A0EBC76 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10828.5 ms
load=0.0 ms prefill=4771.4 ms
first_token=4904.3 ms generation=5959.5 ms total_runtime=10770.5 ms
json_decode=0.9 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=195 output_tokens=21
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:22:36Z rss_mb=641 footprint_mb=246 available_mb=unavailable | after_context_ready@2026-12-03T22:22:36Z rss_mb=641 footprint_mb=246 available_mb=unavailable | before_prefill@2026-12-03T22:22:36Z rss_mb=642 footprint_mb=246 available_mb=unavailable | after_prefill@2026-12-03T22:22:41Z rss_mb=653 footprint_mb=243 available_mb=unavailable | generation_0@2026-12-03T22:22:41Z rss_mb=653 footprint_mb=243 available_mb=unavailable | after_generation@2026-12-03T22:22:47Z rss_mb=671 footprint_mb=246 available_mb=unavailable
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
{"title":"Проверять прибор","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2671AB5A-5D07-4E96-BBEE-704EAA98D5DD status=failed started=2026-12-03T22:22:47Z finished=2026-12-03T22:23:01Z
json_attempt_id=2671AB5A-5D07-4E96-BBEE-704EAA98D5DD json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=13964.0 ms
load=0.0 ms prefill=5879.3 ms
first_token=6557.5 ms generation=7393.3 ms total_runtime=13770.7 ms
json_decode=1.7 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=20
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:22:47Z rss_mb=671 footprint_mb=246 available_mb=unavailable | after_context_ready@2026-12-03T22:22:47Z rss_mb=671 footprint_mb=246 available_mb=unavailable | before_prefill@2026-12-03T22:22:47Z rss_mb=662 footprint_mb=246 available_mb=unavailable | after_prefill@2026-12-03T22:22:53Z rss_mb=622 footprint_mb=243 available_mb=unavailable | generation_0@2026-12-03T22:22:53Z rss_mb=622 footprint_mb=243 available_mb=unavailable | after_generation@2026-12-03T22:23:01Z rss_mb=629 footprint_mb=246 available_mb=unavailable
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
Error: ContractError(code: "recurrence_unsupported", detail: "Ordinal weekday recurrence")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Каждый второй понедельник в 10 утра проверить отчёт","issues":["recurrence_unsupported"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=144EC37C-EF94-4D4A-933E-7906447B48D2 status=failed started=2026-12-03T22:23:01Z finished=2026-12-03T22:23:21Z
json_attempt_id=144EC37C-EF94-4D4A-933E-7906447B48D2 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=20332.7 ms
load=0.0 ms prefill=5776.1 ms
first_token=5948.6 ms generation=14378.8 ms total_runtime=20265.4 ms
json_decode=1.1 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=34
resident_mb=646 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:23:01Z rss_mb=631 footprint_mb=246 available_mb=unavailable | after_context_ready@2026-12-03T22:23:01Z rss_mb=631 footprint_mb=246 available_mb=unavailable | before_prefill@2026-12-03T22:23:01Z rss_mb=639 footprint_mb=246 available_mb=unavailable | after_prefill@2026-12-03T22:23:07Z rss_mb=646 footprint_mb=244 available_mb=unavailable | generation_0@2026-12-03T22:23:07Z rss_mb=646 footprint_mb=244 available_mb=unavailable | after_generation@2026-12-03T22:23:21Z rss_mb=623 footprint_mb=247 available_mb=unavailable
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
Error: ContractError(code: "request_incomplete", detail: "Alternative source conditions")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","issues":["request_incomplete"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=52CC516E-83CE-4318-B5A6-1A7072DA4993 status=failed started=2026-12-03T22:23:21Z finished=2026-12-03T22:23:36Z
json_attempt_id=52CC516E-83CE-4318-B5A6-1A7072DA4993 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=14586.8 ms
load=0.0 ms prefill=5818.4 ms
first_token=5956.9 ms generation=8595.6 ms total_runtime=14488.0 ms
json_decode=1.1 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=203 output_tokens=27
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:23:21Z rss_mb=625 footprint_mb=247 available_mb=unavailable | after_context_ready@2026-12-03T22:23:21Z rss_mb=625 footprint_mb=247 available_mb=unavailable | before_prefill@2026-12-03T22:23:21Z rss_mb=633 footprint_mb=247 available_mb=unavailable | after_prefill@2026-12-03T22:23:27Z rss_mb=659 footprint_mb=244 available_mb=unavailable | generation_0@2026-12-03T22:23:27Z rss_mb=659 footprint_mb=244 available_mb=unavailable | after_generation@2026-12-03T22:23:36Z rss_mb=669 footprint_mb=247 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","issues":["date_past"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AC9DDC1C-468A-4920-8C68-C1B83BCB125A status=failed started=2026-12-03T22:23:36Z finished=2026-12-03T22:23:47Z
json_attempt_id=AC9DDC1C-468A-4920-8C68-C1B83BCB125A json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11570.5 ms
load=0.0 ms prefill=5946.8 ms
first_token=6221.8 ms generation=5080.5 ms total_runtime=11452.0 ms
json_decode=1.2 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=18
resident_mb=665 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:23:36Z rss_mb=665 footprint_mb=247 available_mb=unavailable | after_context_ready@2026-12-03T22:23:36Z rss_mb=665 footprint_mb=247 available_mb=unavailable | before_prefill@2026-12-03T22:23:36Z rss_mb=665 footprint_mb=247 available_mb=unavailable | after_prefill@2026-12-03T22:23:42Z rss_mb=624 footprint_mb=245 available_mb=unavailable | generation_0@2026-12-03T22:23:42Z rss_mb=624 footprint_mb=245 available_mb=unavailable | after_generation@2026-12-03T22:23:47Z rss_mb=608 footprint_mb=248 available_mb=unavailable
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
{"title":"Купить хлеб","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=62D54552-4743-497B-A3F6-E330831ED95A status=failed started=2026-12-03T22:23:47Z finished=2026-12-03T22:23:57Z
json_attempt_id=62D54552-4743-497B-A3F6-E330831ED95A json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10110.4 ms
load=0.0 ms prefill=5036.8 ms
first_token=5185.6 ms generation=4947.6 ms total_runtime=10043.4 ms
json_decode=0.6 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=18
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:23:47Z rss_mb=610 footprint_mb=248 available_mb=unavailable | after_context_ready@2026-12-03T22:23:47Z rss_mb=610 footprint_mb=248 available_mb=unavailable | before_prefill@2026-12-03T22:23:47Z rss_mb=618 footprint_mb=248 available_mb=unavailable | after_prefill@2026-12-03T22:23:52Z rss_mb=645 footprint_mb=245 available_mb=unavailable | generation_0@2026-12-03T22:23:52Z rss_mb=645 footprint_mb=245 available_mb=unavailable | after_generation@2026-12-03T22:23:57Z rss_mb=670 footprint_mb=248 available_mb=unavailable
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
Error: ContractError(code: "parameters_conflict", detail: "Competing source conditions")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Завтра в 12:00 через 45 минут позвонить Кире","issues":["parameters_conflict"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D5B3F535-D270-4842-A973-068D19204C7C status=failed started=2026-12-03T22:23:57Z finished=2026-12-03T22:24:15Z
json_attempt_id=D5B3F535-D270-4842-A973-068D19204C7C json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=18195.7 ms
load=0.0 ms prefill=6633.7 ms
first_token=6808.2 ms generation=11159.7 ms total_runtime=18104.4 ms
json_decode=1.6 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=208 output_tokens=42
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:23:57Z rss_mb=671 footprint_mb=249 available_mb=unavailable | after_context_ready@2026-12-03T22:23:57Z rss_mb=671 footprint_mb=249 available_mb=unavailable | before_prefill@2026-12-03T22:23:57Z rss_mb=667 footprint_mb=249 available_mb=unavailable | after_prefill@2026-12-03T22:24:04Z rss_mb=630 footprint_mb=246 available_mb=unavailable | generation_0@2026-12-03T22:24:04Z rss_mb=630 footprint_mb=246 available_mb=unavailable | after_generation@2026-12-03T22:24:15Z rss_mb=603 footprint_mb=249 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить молока","issues":["date_past"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B329F114-A5FA-4010-B898-D6731ECB9795 status=failed started=2026-12-03T22:24:16Z finished=2026-12-03T22:24:26Z
json_attempt_id=B329F114-A5FA-4010-B898-D6731ECB9795 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10316.4 ms
load=0.0 ms prefill=4987.3 ms
first_token=5199.7 ms generation=5074.2 ms total_runtime=10188.7 ms
json_decode=0.3 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=190 output_tokens=18
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:24:16Z rss_mb=604 footprint_mb=249 available_mb=unavailable | after_context_ready@2026-12-03T22:24:16Z rss_mb=604 footprint_mb=249 available_mb=unavailable | before_prefill@2026-12-03T22:24:16Z rss_mb=612 footprint_mb=249 available_mb=unavailable | after_prefill@2026-12-03T22:24:21Z rss_mb=643 footprint_mb=247 available_mb=unavailable | generation_0@2026-12-03T22:24:21Z rss_mb=643 footprint_mb=247 available_mb=unavailable | after_generation@2026-12-03T22:24:26Z rss_mb=670 footprint_mb=250 available_mb=unavailable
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
{"title":"Купить хлеб","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9E680E7B-1190-4B74-93E2-543E49007671 status=failed started=2026-12-03T22:24:26Z finished=2026-12-03T22:24:37Z
json_attempt_id=9E680E7B-1190-4B74-93E2-543E49007671 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11418.3 ms
load=0.0 ms prefill=6062.7 ms
first_token=6302.4 ms generation=5187.3 ms total_runtime=11331.6 ms
json_decode=0.6 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=185 text_budget_tokens=1351 input_limit=1536
input_tokens=204 output_tokens=18
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:24:26Z rss_mb=670 footprint_mb=250 available_mb=unavailable | after_context_ready@2026-12-03T22:24:26Z rss_mb=670 footprint_mb=250 available_mb=unavailable | before_prefill@2026-12-03T22:24:26Z rss_mb=671 footprint_mb=250 available_mb=unavailable | after_prefill@2026-12-03T22:24:32Z rss_mb=577 footprint_mb=247 available_mb=unavailable | generation_0@2026-12-03T22:24:32Z rss_mb=577 footprint_mb=247 available_mb=unavailable | after_generation@2026-12-03T22:24:37Z rss_mb=660 footprint_mb=250 available_mb=unavailable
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
{"title":"Забрать посылку","dayOffset":1,"hour":18,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2D3EA478-C9EE-467D-A871-04E55E3FDBDB status=success started=2026-12-03T22:24:37Z finished=2026-12-03T22:24:53Z
json_attempt_id=2D3EA478-C9EE-467D-A871-04E55E3FDBDB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=15393.3 ms
load=0.0 ms prefill=6270.8 ms
first_token=6770.2 ms generation=8746.5 ms total_runtime=15172.6 ms
json_decode=3.2 ms validation=154.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=208 output_tokens=27
resident_mb=662 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:24:37Z rss_mb=662 footprint_mb=251 available_mb=unavailable | after_context_ready@2026-12-03T22:24:37Z rss_mb=662 footprint_mb=251 available_mb=unavailable | before_prefill@2026-12-03T22:24:38Z rss_mb=670 footprint_mb=251 available_mb=unavailable | after_prefill@2026-12-03T22:24:44Z rss_mb=608 footprint_mb=248 available_mb=unavailable | generation_0@2026-12-03T22:24:44Z rss_mb=608 footprint_mb=248 available_mb=unavailable | after_generation@2026-12-03T22:24:53Z rss_mb=631 footprint_mb=251 available_mb=unavailable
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
{"title":"Купить молока","dayOffset":1,"hour":10,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7DA1281A-9DF5-4B71-A2B1-7083101C536C status=success started=2026-12-03T22:24:53Z finished=2026-12-03T22:25:04Z
json_attempt_id=7DA1281A-9DF5-4B71-A2B1-7083101C536C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11657.7 ms
load=0.0 ms prefill=5171.9 ms
first_token=5304.3 ms generation=6293.4 ms total_runtime=11515.8 ms
json_decode=0.4 ms validation=90.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=22
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:24:53Z rss_mb=634 footprint_mb=252 available_mb=unavailable | after_context_ready@2026-12-03T22:24:53Z rss_mb=634 footprint_mb=252 available_mb=unavailable | before_prefill@2026-12-03T22:24:53Z rss_mb=642 footprint_mb=252 available_mb=unavailable | after_prefill@2026-12-03T22:24:58Z rss_mb=645 footprint_mb=250 available_mb=unavailable | generation_0@2026-12-03T22:24:58Z rss_mb=645 footprint_mb=250 available_mb=unavailable | after_generation@2026-12-03T22:25:04Z rss_mb=668 footprint_mb=253 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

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
{"title":"Заменить фильтр в кувшине"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=247F1368-5C8C-4E10-B5B2-21B88FCA4573 status=success started=2026-12-03T22:25:04Z finished=2026-12-03T22:25:13Z
json_attempt_id=247F1368-5C8C-4E10-B5B2-21B88FCA4573 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=8328.0 ms
load=0.0 ms prefill=4765.0 ms
first_token=4920.9 ms generation=3305.9 ms total_runtime=8155.3 ms
json_decode=0.3 ms validation=111.7 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=12
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:25:04Z rss_mb=669 footprint_mb=253 available_mb=unavailable | after_context_ready@2026-12-03T22:25:04Z rss_mb=669 footprint_mb=253 available_mb=unavailable | before_prefill@2026-12-03T22:25:05Z rss_mb=670 footprint_mb=253 available_mb=unavailable | after_prefill@2026-12-03T22:25:09Z rss_mb=662 footprint_mb=251 available_mb=unavailable | generation_0@2026-12-03T22:25:09Z rss_mb=662 footprint_mb=251 available_mb=unavailable | after_generation@2026-12-03T22:25:13Z rss_mb=672 footprint_mb=253 available_mb=unavailable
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
{"title":"Продлить абонемент","year":2027,"month":1,"day":12,"calendar":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=02873DBB-C5A4-4401-96E1-6FAE143898C4 status=success started=2026-12-03T22:25:13Z finished=2026-12-03T22:26:06Z
json_attempt_id=02873DBB-C5A4-4401-96E1-6FAE143898C4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=52800.8 ms
load=0.0 ms prefill=27925.8 ms
first_token=28323.6 ms generation=23914.9 ms total_runtime=52080.7 ms
json_decode=21.2 ms validation=605.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=208 output_tokens=30
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:25:13Z rss_mb=672 footprint_mb=253 available_mb=unavailable | after_context_ready@2026-12-03T22:25:13Z rss_mb=672 footprint_mb=253 available_mb=unavailable | before_prefill@2026-12-03T22:25:13Z rss_mb=673 footprint_mb=253 available_mb=unavailable | after_prefill@2026-12-03T22:25:41Z rss_mb=179 footprint_mb=254 available_mb=unavailable | generation_0@2026-12-03T22:25:41Z rss_mb=178 footprint_mb=254 available_mb=unavailable | after_generation@2026-12-03T22:26:05Z rss_mb=622 footprint_mb=254 available_mb=unavailable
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
{"title":"Отправить чертёж","dayOffset":1,"hour":16,"minute":25,"alarm":false,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B8FD5F84-9A02-4575-8D08-D8526DF998AE status=success started=2026-12-03T22:26:07Z finished=2026-12-03T22:26:29Z
json_attempt_id=B8FD5F84-9A02-4575-8D08-D8526DF998AE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=22052.5 ms
load=0.0 ms prefill=7074.7 ms
first_token=7450.0 ms generation=14454.5 ms total_runtime=21861.9 ms
json_decode=1.4 ms validation=118.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=210 output_tokens=36
resident_mb=653 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:26:07Z rss_mb=626 footprint_mb=255 available_mb=unavailable | after_context_ready@2026-12-03T22:26:07Z rss_mb=626 footprint_mb=255 available_mb=unavailable | before_prefill@2026-12-03T22:26:07Z rss_mb=635 footprint_mb=255 available_mb=unavailable | after_prefill@2026-12-03T22:26:15Z rss_mb=653 footprint_mb=252 available_mb=unavailable | generation_0@2026-12-03T22:26:15Z rss_mb=653 footprint_mb=252 available_mb=unavailable | after_generation@2026-12-03T22:26:29Z rss_mb=608 footprint_mb=255 available_mb=unavailable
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
{"title":"Забрать костюм из ателье","hour":7,"minute":40}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=842CA906-30CB-49AC-A045-8EFE94369325 status=success started=2026-12-03T22:26:29Z finished=2026-12-03T22:26:44Z
json_attempt_id=842CA906-30CB-49AC-A045-8EFE94369325 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=14325.6 ms
load=0.0 ms prefill=7152.9 ms
first_token=7417.2 ms generation=6856.8 ms total_runtime=14147.4 ms
json_decode=0.4 ms validation=110.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=200 output_tokens=21
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:26:29Z rss_mb=612 footprint_mb=257 available_mb=unavailable | after_context_ready@2026-12-03T22:26:29Z rss_mb=612 footprint_mb=257 available_mb=unavailable | before_prefill@2026-12-03T22:26:29Z rss_mb=620 footprint_mb=257 available_mb=unavailable | after_prefill@2026-12-03T22:26:37Z rss_mb=626 footprint_mb=254 available_mb=unavailable | generation_0@2026-12-03T22:26:37Z rss_mb=626 footprint_mb=254 available_mb=unavailable | after_generation@2026-12-03T22:26:43Z rss_mb=671 footprint_mb=257 available_mb=unavailable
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
{"title":"Достать тесто","relativeMinutes":95}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=16F09155-FF06-4803-B91F-F9DD20FD2C0B status=success started=2026-12-03T22:26:44Z finished=2026-12-03T22:26:54Z
json_attempt_id=16F09155-FF06-4803-B91F-F9DD20FD2C0B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10322.5 ms
load=0.0 ms prefill=5593.2 ms
first_token=5743.4 ms generation=4501.4 ms total_runtime=10138.1 ms
json_decode=0.2 ms validation=127.1 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=14
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:26:44Z rss_mb=673 footprint_mb=258 available_mb=unavailable | after_context_ready@2026-12-03T22:26:44Z rss_mb=673 footprint_mb=258 available_mb=unavailable | before_prefill@2026-12-03T22:26:44Z rss_mb=673 footprint_mb=258 available_mb=unavailable | after_prefill@2026-12-03T22:26:49Z rss_mb=638 footprint_mb=255 available_mb=unavailable | generation_0@2026-12-03T22:26:49Z rss_mb=638 footprint_mb=255 available_mb=unavailable | after_generation@2026-12-03T22:26:54Z rss_mb=669 footprint_mb=259 available_mb=unavailable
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
{"title":"Разбирать архив","hour":19,"minute":15,"repeatUnit":"weekdays","interval":1,"weekdays":[5,7]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=75092BB2-E1BB-4C43-A942-7407CB051A84 status=success started=2026-12-03T22:26:54Z finished=2026-12-03T22:27:51Z
json_attempt_id=75092BB2-E1BB-4C43-A942-7407CB051A84 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=56628.6 ms
load=0.0 ms prefill=5867.3 ms
first_token=6296.3 ms generation=50231.2 ms total_runtime=56307.2 ms
json_decode=4.9 ms validation=243.9 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=35
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:26:54Z rss_mb=670 footprint_mb=259 available_mb=unavailable | after_context_ready@2026-12-03T22:26:54Z rss_mb=671 footprint_mb=259 available_mb=unavailable | before_prefill@2026-12-03T22:26:54Z rss_mb=673 footprint_mb=259 available_mb=unavailable | after_prefill@2026-12-03T22:27:00Z rss_mb=640 footprint_mb=257 available_mb=unavailable | generation_0@2026-12-03T22:27:00Z rss_mb=640 footprint_mb=257 available_mb=unavailable | after_generation@2026-12-03T22:27:50Z rss_mb=621 footprint_mb=260 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v07: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C37FF1A8-520D-485A-9268-57F7136EFB43 status=failed started=2026-12-03T22:27:51Z finished=2026-12-03T22:29:03Z
json_attempt_id=C37FF1A8-520D-485A-9268-57F7136EFB43 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=72099.0 ms
load=0.0 ms prefill=68309.7 ms
first_token=unavailable generation=unavailable total_runtime=72003.4 ms
json_decode=unavailable validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=0
resident_mb=626 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:27:51Z rss_mb=626 footprint_mb=260 available_mb=unavailable | after_context_ready@2026-12-03T22:27:51Z rss_mb=626 footprint_mb=260 available_mb=unavailable | before_prefill@2026-12-03T22:27:51Z rss_mb=634 footprint_mb=260 available_mb=unavailable | failed_native_operation@2026-12-03T22:28:59Z rss_mb=401 footprint_mb=258 available_mb=unavailable | after_unload@2026-12-03T22:29:03Z rss_mb=62 footprint_mb=126 available_mb=unavailable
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
{"title":"Протирать датчик","repeatUnit":"hours","interval":3,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6AF37E39-B3DB-4431-BD90-A519C99AA2B0 status=success started=2026-12-03T22:29:03Z finished=2026-12-03T22:29:21Z
json_attempt_id=6AF37E39-B3DB-4431-BD90-A519C99AA2B0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=18502.2 ms
load=4445.1 ms prefill=6265.7 ms
first_token=10956.4 ms generation=7153.6 ms total_runtime=17899.7 ms
json_decode=2.7 ms validation=171.8 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=201 output_tokens=22
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:29:03Z rss_mb=65 footprint_mb=126 available_mb=unavailable | after_weights_load@2026-12-03T22:29:08Z rss_mb=626 footprint_mb=150 available_mb=unavailable | after_context_ready@2026-12-03T22:29:08Z rss_mb=678 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T22:29:08Z rss_mb=678 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T22:29:14Z rss_mb=685 footprint_mb=235 available_mb=unavailable | generation_0@2026-12-03T22:29:14Z rss_mb=685 footprint_mb=235 available_mb=unavailable | after_generation@2026-12-03T22:29:21Z rss_mb=684 footprint_mb=262 available_mb=unavailable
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
{"title":"Оформить страховку","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=73B54E3F-F493-4DCD-A769-AF5E4A164CC5 status=failed started=2026-12-03T22:29:22Z finished=2026-12-03T22:29:34Z
json_attempt_id=73B54E3F-F493-4DCD-A769-AF5E4A164CC5 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=12006.8 ms
load=0.0 ms prefill=6220.2 ms
first_token=6338.0 ms generation=5659.7 ms total_runtime=11928.6 ms
json_decode=1.1 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=21
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:29:22Z rss_mb=686 footprint_mb=262 available_mb=unavailable | after_context_ready@2026-12-03T22:29:22Z rss_mb=686 footprint_mb=262 available_mb=unavailable | before_prefill@2026-12-03T22:29:22Z rss_mb=692 footprint_mb=262 available_mb=unavailable | after_prefill@2026-12-03T22:29:28Z rss_mb=676 footprint_mb=259 available_mb=unavailable | generation_0@2026-12-03T22:29:28Z rss_mb=676 footprint_mb=259 available_mb=unavailable | after_generation@2026-12-03T22:29:34Z rss_mb=684 footprint_mb=263 available_mb=unavailable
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
{"title":"Встретить курьера","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9BD45FDF-F669-44E5-8DB4-0CB707E8D360 status=failed started=2026-12-03T22:29:34Z finished=2026-12-03T22:29:45Z
json_attempt_id=9BD45FDF-F669-44E5-8DB4-0CB707E8D360 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11460.3 ms
load=0.0 ms prefill=6208.8 ms
first_token=6320.7 ms generation=5087.8 ms total_runtime=11325.2 ms
json_decode=0.6 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=200 output_tokens=22
resident_mb=683 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:29:34Z rss_mb=683 footprint_mb=263 available_mb=unavailable | after_context_ready@2026-12-03T22:29:34Z rss_mb=683 footprint_mb=263 available_mb=unavailable | before_prefill@2026-12-03T22:29:34Z rss_mb=680 footprint_mb=263 available_mb=unavailable | after_prefill@2026-12-03T22:29:40Z rss_mb=619 footprint_mb=260 available_mb=unavailable | generation_0@2026-12-03T22:29:40Z rss_mb=619 footprint_mb=260 available_mb=unavailable | after_generation@2026-12-03T22:29:45Z rss_mb=664 footprint_mb=263 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Вернуть ключи","issues":["date_past"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=43EB1E33-7E8F-416B-8EFE-5ABE2390E7B8 status=failed started=2026-12-03T22:29:45Z finished=2026-12-03T22:29:55Z
json_attempt_id=43EB1E33-7E8F-416B-8EFE-5ABE2390E7B8 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9431.6 ms
load=0.0 ms prefill=4300.5 ms
first_token=4414.6 ms generation=5001.4 ms total_runtime=9341.7 ms
json_decode=3.9 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=20
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:29:46Z rss_mb=665 footprint_mb=263 available_mb=unavailable | after_context_ready@2026-12-03T22:29:46Z rss_mb=666 footprint_mb=263 available_mb=unavailable | before_prefill@2026-12-03T22:29:46Z rss_mb=671 footprint_mb=263 available_mb=unavailable | after_prefill@2026-12-03T22:29:50Z rss_mb=661 footprint_mb=261 available_mb=unavailable | generation_0@2026-12-03T22:29:50Z rss_mb=661 footprint_mb=261 available_mb=unavailable | after_generation@2026-12-03T22:29:55Z rss_mb=671 footprint_mb=264 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Обновить пропуск","issues":["date_past"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=12760D17-EDAF-4043-AE81-DC77AB47A43B status=failed started=2026-12-03T22:29:55Z finished=2026-12-03T22:30:05Z
json_attempt_id=12760D17-EDAF-4043-AE81-DC77AB47A43B json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10245.1 ms
load=0.0 ms prefill=4984.4 ms
first_token=5079.0 ms generation=5174.8 ms total_runtime=10179.1 ms
json_decode=0.3 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=21
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:29:55Z rss_mb=671 footprint_mb=264 available_mb=unavailable | after_context_ready@2026-12-03T22:29:55Z rss_mb=671 footprint_mb=264 available_mb=unavailable | before_prefill@2026-12-03T22:29:55Z rss_mb=672 footprint_mb=264 available_mb=unavailable | after_prefill@2026-12-03T22:30:00Z rss_mb=639 footprint_mb=261 available_mb=unavailable | generation_0@2026-12-03T22:30:00Z rss_mb=639 footprint_mb=261 available_mb=unavailable | after_generation@2026-12-03T22:30:05Z rss_mb=672 footprint_mb=264 available_mb=unavailable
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
Error: ContractError(code: "request_incomplete", detail: "Alternative source conditions")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Отнести книги в библиотеку","issues":["request_incomplete"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=32C1C062-5F55-464A-AB76-D1DB8D6161D9 status=failed started=2026-12-03T22:30:05Z finished=2026-12-03T22:30:16Z
json_attempt_id=32C1C062-5F55-464A-AB76-D1DB8D6161D9 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10960.8 ms
load=0.0 ms prefill=4425.7 ms
first_token=4631.3 ms generation=6382.0 ms total_runtime=10870.0 ms
json_decode=0.8 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=26
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:30:05Z rss_mb=672 footprint_mb=264 available_mb=unavailable | after_context_ready@2026-12-03T22:30:05Z rss_mb=672 footprint_mb=264 available_mb=unavailable | before_prefill@2026-12-03T22:30:05Z rss_mb=672 footprint_mb=264 available_mb=unavailable | after_prefill@2026-12-03T22:30:10Z rss_mb=659 footprint_mb=261 available_mb=unavailable | generation_0@2026-12-03T22:30:10Z rss_mb=659 footprint_mb=261 available_mb=unavailable | after_generation@2026-12-03T22:30:16Z rss_mb=664 footprint_mb=265 available_mb=unavailable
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
Error: ContractError(code: "parameters_conflict", detail: "Competing source conditions")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Полить рассаду","issues":["parameters_conflict"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C49FF0B2-D1EE-46E2-9878-14EA16C5923C status=failed started=2026-12-03T22:30:16Z finished=2026-12-03T22:30:31Z
json_attempt_id=C49FF0B2-D1EE-46E2-9878-14EA16C5923C json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=14828.7 ms
load=0.0 ms prefill=4907.8 ms
first_token=5202.3 ms generation=9619.9 ms total_runtime=14746.7 ms
json_decode=3.0 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=203 output_tokens=25
resident_mb=666 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:30:16Z rss_mb=666 footprint_mb=265 available_mb=unavailable | after_context_ready@2026-12-03T22:30:16Z rss_mb=666 footprint_mb=265 available_mb=unavailable | before_prefill@2026-12-03T22:30:16Z rss_mb=671 footprint_mb=265 available_mb=unavailable | after_prefill@2026-12-03T22:30:21Z rss_mb=655 footprint_mb=262 available_mb=unavailable | generation_0@2026-12-03T22:30:21Z rss_mb=655 footprint_mb=262 available_mb=unavailable | after_generation@2026-12-03T22:30:31Z rss_mb=619 footprint_mb=265 available_mb=unavailable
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
Error: conflictingFields("Conflicting explicit preferences in source")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить насос","issues":["parameters_conflict"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D36247F5-E54F-4464-8EFD-22E137E468AA status=failed started=2026-12-03T22:30:31Z finished=2026-12-03T22:30:52Z
json_attempt_id=D36247F5-E54F-4464-8EFD-22E137E468AA json_is_current=true
engine=Local LLM stage=semanticValidation code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=20709.2 ms
load=0.0 ms prefill=9444.4 ms
first_token=11069.3 ms generation=10567.1 ms total_runtime=20392.3 ms
json_decode=2.3 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=207 output_tokens=23
resident_mb=623 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:30:31Z rss_mb=601 footprint_mb=266 available_mb=unavailable | after_context_ready@2026-12-03T22:30:31Z rss_mb=601 footprint_mb=266 available_mb=unavailable | before_prefill@2026-12-03T22:30:32Z rss_mb=608 footprint_mb=266 available_mb=unavailable | after_prefill@2026-12-03T22:30:41Z rss_mb=590 footprint_mb=263 available_mb=unavailable | generation_0@2026-12-03T22:30:41Z rss_mb=590 footprint_mb=263 available_mb=unavailable | after_generation@2026-12-03T22:30:52Z rss_mb=623 footprint_mb=266 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r08: RUNTIME_FAILURE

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
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{"title":"Кажд
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=888188E8-6E66-4408-98A5-09668925924D status=failed started=2026-12-03T22:30:52Z finished=2026-12-03T22:32:26Z
json_attempt_id=888188E8-6E66-4408-98A5-09668925924D json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=94618.5 ms
load=0.0 ms prefill=7379.4 ms
first_token=8090.4 ms generation=65912.7 ms total_runtime=94481.3 ms
json_decode=unavailable validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=5
resident_mb=626 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:30:52Z rss_mb=626 footprint_mb=266 available_mb=unavailable | after_context_ready@2026-12-03T22:30:52Z rss_mb=626 footprint_mb=266 available_mb=unavailable | before_prefill@2026-12-03T22:30:52Z rss_mb=635 footprint_mb=266 available_mb=unavailable | after_prefill@2026-12-03T22:30:59Z rss_mb=602 footprint_mb=264 available_mb=unavailable | generation_0@2026-12-03T22:30:59Z rss_mb=602 footprint_mb=264 available_mb=unavailable | failed_native_operation@2026-12-03T22:32:06Z rss_mb=164 footprint_mb=269 available_mb=unavailable | after_unload@2026-12-03T22:32:26Z rss_mb=17 footprint_mb=134 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
