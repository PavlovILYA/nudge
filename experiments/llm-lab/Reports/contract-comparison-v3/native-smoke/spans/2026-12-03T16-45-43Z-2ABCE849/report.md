# LLM Lab 2026-12-03T16-45-43Z-2ABCE849

Contract: spans-v3. Fixed contexts; exact final draft comparison.

Correct: 6/8 (75.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 6 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 2 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 8/8. Runtime mean: 16147.7 ms; median: 17024.4 ms; p95 (nearest rank): 17689.8 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| preferences | 1 | 1 |
| relative | 1 | 1 |
| repeat | 0 | 1 |
| speech_spacing | 1 | 1 |
| undated | 1 | 1 |
| weekly | 2 | 2 |
| word_order | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| tomorrow_milk_late_clock | FALSE_REJECTION |
| speech_spaced_noon | PASS |
| weekly_sunday_noon | PASS |
| weekly_multiple | PASS |
| tomorrow_alarm_off | PASS |
| relative_45 | PASS |
| every_five_minutes | FALSE_REJECTION |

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
 "actionText": "Сходить в магазин"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4B713EDE-BFFB-4490-A099-2125DFCF715C status=success started=2026-12-03T16:45:43Z finished=2026-12-03T16:45:55Z
json_attempt_id=4B713EDE-BFFB-4490-A099-2125DFCF715C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12334.1 ms
load=740.0 ms prefill=8002.1 ms
first_token=9297.4 ms generation=2991.3 ms total_runtime=12195.1 ms
json_decode=1.3 ms validation=22.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=501 output_tokens=15
resident_mb=805 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T16:45:43Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T16:45:44Z rss_mb=677 footprint_mb=97 available_mb=unavailable | after_context_ready@2026-12-03T16:45:44Z rss_mb=722 footprint_mb=142 available_mb=unavailable | before_prefill@2026-12-03T16:45:44Z rss_mb=722 footprint_mb=142 available_mb=unavailable | after_prefill@2026-12-03T16:45:52Z rss_mb=758 footprint_mb=179 available_mb=unavailable | generation_0@2026-12-03T16:45:52Z rss_mb=758 footprint_mb=179 available_mb=unavailable | after_generation@2026-12-03T16:45:55Z rss_mb=805 footprint_mb=188 available_mb=unavailable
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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Напомни мне завтра купить молока в 10 утра",
 "dateText": "завтра",
 "timeText": "в 10 утра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=32200BBF-A819-4445-9DAB-5AE707D5F32B status=failed started=2026-12-03T16:45:55Z finished=2026-12-03T16:46:12Z
json_attempt_id=32200BBF-A819-4445-9DAB-5AE707D5F32B json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17133.8 ms
load=0.0 ms prefill=7893.3 ms
first_token=7983.0 ms generation=9208.5 ms total_runtime=17113.8 ms
json_decode=0.3 ms validation=8.1 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=46
resident_mb=808 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:45:55Z rss_mb=804 footprint_mb=187 available_mb=unavailable | after_context_ready@2026-12-03T16:45:55Z rss_mb=804 footprint_mb=187 available_mb=unavailable | before_prefill@2026-12-03T16:45:55Z rss_mb=804 footprint_mb=187 available_mb=unavailable | after_prefill@2026-12-03T16:46:03Z rss_mb=785 footprint_mb=187 available_mb=unavailable | generation_0@2026-12-03T16:46:03Z rss_mb=785 footprint_mb=187 available_mb=unavailable | after_generation@2026-12-03T16:46:12Z rss_mb=808 footprint_mb=190 available_mb=unavailable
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
 "actionText": "позвонить Кире",
 "dateText": "завтра",
 "timeText": "в 12:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BC70F7FB-BF6B-4643-BF78-FABE5E460C2E status=success started=2026-12-03T16:46:12Z finished=2026-12-03T16:46:29Z
json_attempt_id=BC70F7FB-BF6B-4643-BF78-FABE5E460C2E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16969.5 ms
load=0.0 ms prefill=8224.6 ms
first_token=8318.0 ms generation=8688.0 ms total_runtime=16934.9 ms
json_decode=0.3 ms validation=23.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=515 output_tokens=44
resident_mb=806 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:46:12Z rss_mb=806 footprint_mb=189 available_mb=unavailable | after_context_ready@2026-12-03T16:46:12Z rss_mb=806 footprint_mb=189 available_mb=unavailable | before_prefill@2026-12-03T16:46:12Z rss_mb=806 footprint_mb=189 available_mb=unavailable | after_prefill@2026-12-03T16:46:20Z rss_mb=787 footprint_mb=188 available_mb=unavailable | generation_0@2026-12-03T16:46:20Z rss_mb=787 footprint_mb=188 available_mb=unavailable | after_generation@2026-12-03T16:46:29Z rss_mb=753 footprint_mb=195 available_mb=unavailable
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
 "actionText": "Позвонить маме",
 "timeText": "в 12:00",
 "repeatText": "Каждое воскресенье"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F7FD9924-5EE8-4E7A-9A65-F506E185E756 status=success started=2026-12-03T16:46:29Z finished=2026-12-03T16:46:46Z
json_attempt_id=F7FD9924-5EE8-4E7A-9A65-F506E185E756 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16947.7 ms
load=0.0 ms prefill=8371.3 ms
first_token=8475.2 ms generation=8522.1 ms total_runtime=16922.5 ms
json_decode=0.3 ms validation=14.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=514 output_tokens=44
resident_mb=752 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:46:29Z rss_mb=752 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T16:46:29Z rss_mb=752 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T16:46:29Z rss_mb=759 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T16:46:38Z rss_mb=699 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T16:46:38Z rss_mb=699 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T16:46:46Z rss_mb=733 footprint_mb=201 available_mb=unavailable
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
 "actionText": "заниматься спортом",
 "timeText": "в 09:00",
 "repeatText": "Каждый понедельник и пятницу"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A030CDCC-6079-450C-99C0-FA9B5A16147A status=success started=2026-12-03T16:46:46Z finished=2026-12-03T16:47:03Z
json_attempt_id=A030CDCC-6079-450C-99C0-FA9B5A16147A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17329.0 ms
load=0.0 ms prefill=7978.7 ms
first_token=8064.5 ms generation=9314.4 ms total_runtime=17303.5 ms
json_decode=1.4 ms validation=13.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=512 output_tokens=45
resident_mb=733 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:46:46Z rss_mb=731 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T16:46:46Z rss_mb=731 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T16:46:46Z rss_mb=731 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T16:46:54Z rss_mb=701 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T16:46:54Z rss_mb=701 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T16:47:03Z rss_mb=733 footprint_mb=201 available_mb=unavailable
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
 "actionText": "купить хлеб",
 "dateText": "Завтра",
 "timeText": "в 10 утра",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AA8BB90F-89A4-4CBE-AC08-E3F45C37B433 status=success started=2026-12-03T16:47:03Z finished=2026-12-03T16:47:21Z
json_attempt_id=AA8BB90F-89A4-4CBE-AC08-E3F45C37B433 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17718.2 ms
load=0.0 ms prefill=7823.6 ms
first_token=7908.4 ms generation=9855.4 ms total_runtime=17689.8 ms
json_decode=0.3 ms validation=16.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=511 output_tokens=50
resident_mb=733 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:47:03Z rss_mb=731 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T16:47:03Z rss_mb=731 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T16:47:03Z rss_mb=731 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T16:47:11Z rss_mb=712 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T16:47:11Z rss_mb=712 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T16:47:21Z rss_mb=733 footprint_mb=201 available_mb=unavailable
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
 "actionText": "проверить духовку",
 "dateText": "Через 45 минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D8BA0704-DAC1-432F-8AC6-582CC258F625 status=success started=2026-12-03T16:47:21Z finished=2026-12-03T16:47:39Z
json_attempt_id=D8BA0704-DAC1-432F-8AC6-582CC258F625 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17589.9 ms
load=0.0 ms prefill=10483.2 ms
first_token=10815.5 ms generation=7051.0 ms total_runtime=17562.8 ms
json_decode=0.5 ms validation=14.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=29
resident_mb=732 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:47:21Z rss_mb=732 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T16:47:21Z rss_mb=732 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T16:47:21Z rss_mb=732 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T16:47:32Z rss_mb=631 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T16:47:32Z rss_mb=631 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T16:47:39Z rss_mb=679 footprint_mb=206 available_mb=unavailable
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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "проверить прибор",
 "repeatText": "Каждые 5 минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3FCC0E4E-D50B-4A0F-B450-1011C3E19D23 status=failed started=2026-12-03T16:47:39Z finished=2026-12-03T16:47:52Z
json_attempt_id=3FCC0E4E-D50B-4A0F-B450-1011C3E19D23 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=13471.9 ms
load=0.0 ms prefill=8304.8 ms
first_token=8431.0 ms generation=5097.6 ms total_runtime=13459.0 ms
json_decode=0.2 ms validation=2.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=28
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:47:39Z rss_mb=678 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T16:47:39Z rss_mb=678 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T16:47:39Z rss_mb=689 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T16:47:47Z rss_mb=672 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T16:47:47Z rss_mb=672 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T16:47:52Z rss_mb=693 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
