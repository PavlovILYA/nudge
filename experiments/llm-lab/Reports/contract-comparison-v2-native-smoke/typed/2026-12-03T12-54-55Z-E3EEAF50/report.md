# LLM Lab 2026-12-03T12-54-55Z-E3EEAF50

Contract: typed-v2. Fixed contexts; exact final draft comparison.

Correct: 0/8 (0.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 0 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 8 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 8/8. Runtime mean: 11189.3 ms; median: 11263.0 ms; p95 (nearest rank): 15146.7 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| preferences | 0 | 1 |
| relative | 0 | 1 |
| repeat | 0 | 1 |
| speech_spacing | 0 | 1 |
| undated | 0 | 1 |
| weekly | 0 | 2 |
| word_order | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | FALSE_REJECTION |
| tomorrow_milk_late_clock | FALSE_REJECTION |
| speech_spaced_noon | FALSE_REJECTION |
| weekly_sunday_noon | FALSE_REJECTION |
| weekly_multiple | FALSE_REJECTION |
| tomorrow_alarm_off | FALSE_REJECTION |
| relative_45 | FALSE_REJECTION |
| every_five_minutes | FALSE_REJECTION |

## undated_shop: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{"title":"Сходить в магазин","schedule":{"type":"none"},"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=490F9D35-92AB-4745-ADCF-756A59435D80 status=failed started=2026-12-03T12:54:55Z finished=2026-12-03T12:55:04Z
json_attempt_id=490F9D35-92AB-4745-ADCF-756A59435D80 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=9530.3 ms
load=685.3 ms prefill=4870.3 ms
first_token=5923.4 ms generation=3678.8 ms total_runtime=9520.4 ms
json_decode=0.5 ms validation=0.4 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=316 output_tokens=18
resident_mb=797 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T12:54:55Z rss_mb=11 footprint_mb=7 available_mb=unavailable | after_weights_load@2026-12-03T12:54:56Z rss_mb=673 footprint_mb=94 available_mb=unavailable | after_context_ready@2026-12-03T12:54:56Z rss_mb=719 footprint_mb=139 available_mb=unavailable | before_prefill@2026-12-03T12:54:56Z rss_mb=719 footprint_mb=139 available_mb=unavailable | after_prefill@2026-12-03T12:55:00Z rss_mb=755 footprint_mb=176 available_mb=unavailable | generation_0@2026-12-03T12:55:00Z rss_mb=755 footprint_mb=176 available_mb=unavailable | after_generation@2026-12-03T12:55:04Z rss_mb=797 footprint_mb=188 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{"title": "Закупать молоко завтра в 10 утра", "schedule": {"type": "none"}, "alarm": false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3CF6ADBC-FA3D-405A-84D7-C1A1335A3000 status=failed started=2026-12-03T12:55:04Z finished=2026-12-03T12:55:16Z
json_attempt_id=3CF6ADBC-FA3D-405A-84D7-C1A1335A3000 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=11981.4 ms
load=0.0 ms prefill=5460.0 ms
first_token=5560.5 ms generation=6496.4 ms total_runtime=11978.7 ms
json_decode=0.5 ms validation=0.3 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=324 output_tokens=29
resident_mb=795 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:55:04Z rss_mb=795 footprint_mb=187 available_mb=unavailable | after_context_ready@2026-12-03T12:55:04Z rss_mb=795 footprint_mb=187 available_mb=unavailable | before_prefill@2026-12-03T12:55:04Z rss_mb=795 footprint_mb=187 available_mb=unavailable | after_prefill@2026-12-03T12:55:10Z rss_mb=766 footprint_mb=186 available_mb=unavailable | generation_0@2026-12-03T12:55:10Z rss_mb=766 footprint_mb=186 available_mb=unavailable | after_generation@2026-12-03T12:55:16Z rss_mb=707 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Напомни завтра в 12:00 позвонить Кире",
 "schedule": {
 "type": "none"
},
"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B6267D3B-19DD-491D-8684-8C29C86E0445 status=failed started=2026-12-03T12:55:16Z finished=2026-12-03T12:55:31Z
json_attempt_id=B6267D3B-19DD-491D-8684-8C29C86E0445 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=15148.9 ms
load=0.0 ms prefill=5170.4 ms
first_token=5271.9 ms generation=9941.7 ms total_runtime=15146.7 ms
json_decode=0.3 ms validation=0.2 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=330 output_tokens=47
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:55:16Z rss_mb=706 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T12:55:16Z rss_mb=707 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T12:55:16Z rss_mb=717 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T12:55:21Z rss_mb=698 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T12:55:21Z rss_mb=698 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T12:55:31Z rss_mb=720 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{"title": "Будильник", "schedule": {"type": "none"}, "alarm": false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FE2BFB84-07DB-48CF-8C61-AFD4F8C037CE status=failed started=2026-12-03T12:55:31Z finished=2026-12-03T12:55:40Z
json_attempt_id=FE2BFB84-07DB-48CF-8C61-AFD4F8C037CE json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=9046.4 ms
load=0.0 ms prefill=4787.9 ms
first_token=4864.2 ms generation=4246.6 ms total_runtime=9044.4 ms
json_decode=0.3 ms validation=0.1 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=329 output_tokens=23
resident_mb=719 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:55:31Z rss_mb=718 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T12:55:31Z rss_mb=718 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T12:55:31Z rss_mb=719 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T12:55:36Z rss_mb=699 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:55:36Z rss_mb=699 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:55:40Z rss_mb=719 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_multiple: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{"title": "Спорт", "schedule": {"type": "none"}, "alarm": false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BFC4308D-93B8-4372-B9BA-DA81298FAF81 status=failed started=2026-12-03T12:55:40Z finished=2026-12-03T12:55:49Z
json_attempt_id=BFC4308D-93B8-4372-B9BA-DA81298FAF81 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=8663.2 ms
load=0.0 ms prefill=4886.7 ms
first_token=4972.5 ms generation=3762.0 ms total_runtime=8661.2 ms
json_decode=0.3 ms validation=0.2 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=327 output_tokens=20
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:55:40Z rss_mb=718 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T12:55:40Z rss_mb=718 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T12:55:40Z rss_mb=718 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T12:55:45Z rss_mb=691 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:55:45Z rss_mb=691 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:55:49Z rss_mb=721 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_alarm_off: FALSE_REJECTION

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
null
```
Error: ContractError(code: "source_temporal_omitted", detail: "Invented or omitted condition class")

Differences: Expected draft; rejected with source_temporal_omitted

Original generation (before Swift normalization):
```json
{
 "title": "Купить хлеб без будильника",
 "schedule": {
 "type": "none"
},
"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=968AD5F9-D8F3-40CF-BA47-38340D7B2B26 status=failed started=2026-12-03T12:55:49Z finished=2026-12-03T12:56:01Z
json_attempt_id=968AD5F9-D8F3-40CF-BA47-38340D7B2B26 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=12075.7 ms
load=0.0 ms prefill=5150.0 ms
first_token=5232.9 ms generation=6900.8 ms total_runtime=12061.1 ms
json_decode=0.3 ms validation=12.8 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=326 output_tokens=35
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:55:49Z rss_mb=719 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T12:55:49Z rss_mb=719 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T12:55:49Z rss_mb=720 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T12:55:54Z rss_mb=700 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:55:54Z rss_mb=700 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:56:01Z rss_mb=721 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_45: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Через 45 минут проверить духовку",
 "schedule": {
 "type": "none"
},
"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E0792512-3844-4920-951A-7AED6B7F08CB status=failed started=2026-12-03T12:56:01Z finished=2026-12-03T12:56:14Z
json_attempt_id=E0792512-3844-4920-951A-7AED6B7F08CB json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=12556.3 ms
load=0.0 ms prefill=5084.5 ms
first_token=5168.4 ms generation=7459.3 ms total_runtime=12554.4 ms
json_decode=0.3 ms validation=0.1 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=321 output_tokens=38
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:56:01Z rss_mb=720 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T12:56:01Z rss_mb=720 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T12:56:01Z rss_mb=720 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T12:56:06Z rss_mb=700 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:56:06Z rss_mb=700 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:56:14Z rss_mb=721 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_five_minutes: FALSE_REJECTION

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
null
```
Error: ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{"title": "Проверка прибора каждые 5 минут", "schedule": {"type": "none"}, "alarm": false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3CC182F5-8930-484D-89CE-6F92461C7E2B status=failed started=2026-12-03T12:56:14Z finished=2026-12-03T12:56:24Z
json_attempt_id=3CC182F5-8930-484D-89CE-6F92461C7E2B json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=10549.5 ms
load=0.0 ms prefill=4763.1 ms
first_token=4863.7 ms generation=5759.4 ms total_runtime=10547.3 ms
json_decode=0.3 ms validation=0.2 ms
system_tokens=254 fixed_prompt_tokens=311 text_budget_tokens=1225 input_limit=1536
input_tokens=321 output_tokens=27
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:56:14Z rss_mb=720 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T12:56:14Z rss_mb=720 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T12:56:14Z rss_mb=720 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T12:56:18Z rss_mb=693 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:56:18Z rss_mb=693 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:56:24Z rss_mb=721 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
