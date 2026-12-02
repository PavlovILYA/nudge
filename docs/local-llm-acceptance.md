# Nudge 0.6.0 (1): Local LLM acceptance

Эта версия требует ручной проверки на iPhone 13 / iOS 27. Здесь описан план испытаний, а не утверждение, что модель уже прошла их. PR #6 смёржен; новая ветка feat/local-llm от main e353a76. PR не мёрджить без решения пользователя.

## Установка и загрузка

1. Установить новый unsigned IPA поверх Nudge, тем же Apple ID/эффективным Bundle ID, не удаляя приложение. Проверить Settings → 0.6.0.1. Сверить старые задачи, UUID/сроки/звуки, Completed, Snooze, Calendar links и виджеты. Нет сброса SwiftData; новые precision/timezone поля опциональны, nil старой датированной записи означает точное время.
2. До установки модели проверить ручное создание и Apple Dictation. Голосовой экран сообщает о разборе по правилам и предлагает Settings. Установка speech-ресурсов Apple и GGUF — разные функции; отсутствие GGUF не блокирует приложение.
3. Settings → Локальный ИИ: проверить имя/идентификатор iPhone, физическую RAM, Qwen3.5 0.8B Q4_K_M и размер ~580 МБ. Автоматической загрузки нет. Прочитать и подтвердить загрузку, включая предупреждение о мобильном интернете и свободном месте (минимум ~680 МБ).
4. Проверить прогресс, отмену, повтор и сетевую ошибку. Не держать приложение принудительно закрытым во время первоначальной загрузки: это обычная URLSession download, не сервис фоновых загрузок. После скачивания идёт отдельная проверка SHA256/размера/GGUF перед атомарным переносом. Только затем статус «Готова».
5. Удалить модель, проверить ручной/rule-based путь, скачать снова. Удаление скрывает путь от очереди inference, ждёт освобождения native model/context и удаляет файл. Не использовать неполный файл. При прерывании скачивания/проверки staging очищается при следующем запуске. Модель исключена из backup.
6. Отключить Wi-Fi и мобильный интернет. Перезапустить Nudge и проверить установленную модель. SHA проверяется при запуске в фоне, на время проверки inference не объявляется готовым. После «Готова» полный разбор не должен требовать сети. Повторить запуск после reboot/разблокировки.

## Голосовой сценарий

Полная исходная фраза хранится в памяти отдельно от предлагаемого краткого названия. Запись/Continue Dictation редактируют исходник, после Stop запускается одна интерпретация. Результат показывает редактируемое название и параметры. «Исходная фраза» открывает исходник для исправления, название в этот момент не является вторым видимым редактором. «Разобрать заново» — явное действие; inference не запускается на каждый символ. Пока редактируется исходник, Create недоступен до возврата к актуальному результату/повторного разбора. Ручные название/дата/будильник/повтор/Calendar имеют приоритет над запоздавшим ответом.

7. Произнести длинную фразу с паузой, Stop. Увидеть «Анализирую…», краткое название и параметры. Исправить название; создать и проверить именно видимое название. Исправить дату/время/повтор/Calendar до завершения повторного анализа: изменения не должны исчезнуть.
8. Открыть исходник, дописать с клавиатуры, Continue Dictation, Stop. Все части и ручные правки сохраняются; новый разбор получает полный исходник. Очистка начинает новый запрос. Проверить Home/Lock widgets, Face ID, Quick Action и nudge://voice.
9. Запустить разбор, сразу изменить исходник/запросить другой разбор/закрыть экран/уйти в фон. Старый результат не применяется. Нативная отмена кооперативна между вызовами C; один load/Metal decode нельзя гарантированно прервать посередине. После возврата доступны повторный разбор/ручной ввод. Не появляется второй параллельный inference.

## Русские команды (время устройства фиксировать в отчёте)

| Фраза | Что проверить |
|---|---|
| «Сходить в магазин» | Только задача, без даты/сигнала/Calendar |
| «3 декабря купить молока» | Календарный день текущего года, без выдуманного времени, без сигнала; all-day Calendar, если доступен. Если дата уже прошла — уточнение |
| «Напомни купить молока в 18:00» | Ближайшие будущие 18:00 сегодня/завтра, сигнал |
| «Завтра в 10 утра позвонить маме» | Завтрашние 10:00, сигнал, Calendar при настроенном доступе |
| «Через 45 минут проверить духовку» | now +45 минут, сигнал |
| «Каждый вторник в шесть вечера напоминай купить молока» | Краткое название, вторник 18:00, weekdays:[3], сигнал |
| «Каждые 5 минут проверять прибор» | minutes/5, первая будущая точка через 5 минут, без автономной бесконечной цепочки |
| «Каждые 2 часа сделать перерыв» | hours/2, прошедший интервал |
| «Каждые 3 дня в 9 утра поливать цветы» | days/3, локальные 09:00 |
| «Каждые 2 недели в понедельник в 12 проверить фильтр» | weeks/2 с ближайшим понедельником как якорем |
| «Пятого числа каждого месяца оплатить счёт» | months/1/monthDay5, день без выдуманного времени/сигнала |
| «Напомни завтра, но без будильника» | День завтра, явный alarm:false; при недостаточном названии уточнить его |
| «В 18:00 купить молока, но не добавляй в календарь» | Сигнал есть, явный Calendar:false |
| «31 февраля купить молока» | Ошибка/уточнение, не перенос на март |
| «Завтра или послезавтра в девять или десять» | Уточнение, не тихий выбор одного варианта |

Поддержка intent extraction не равна гарантии качества модели. Ошибочный, неполный/неизвестный JSON или противоречивое правило отвергаются. Модель извлекает компоненты, Swift вычисляет даты. Не отправляем запросы на сервер. Установленная 0.8B модель и её фактическое качество проверяются только здесь; модель 2B в каталог не добавлена.

## Даты, defaults и Calendar

10. Ручным путём и через LLM создать одинаковые: без даты / только день / точное время. День не превращается в «00:00» пользовательского будильника; Include time — явное действие. При точном будущем времени сигнал по умолчанию включён, явное «без будильника» имеет приоритет. Если сигнал запрошен без времени, требуется его выбрать, Create заблокирован.
11. Время без дня, уже прошедшее сегодня, должно стать завтрашним. Явная дата в прошлом, невозможный день или DST wall clock требуют исправления, без молчаливого roll-forward. Неуказанный год для явного month/day — текущий; прошедшая дата требует уточнения года. Относительные даты используют Calendar/timezone устройства. День без времени закреплён за сохранённой timezone, UI не должен менять число при смене timezone.
12. При дате и доступном выбранном Calendar новый default включён. Сохранённое явное общее предпочтение Calendar и индивидуальное «без календаря» сохраняются. Добавление даты к недатированной голосовой задаче пересчитывает только нетронутый default. Если нет доступа/календаря, показывается переход в Settings, задача всё равно сохраняется, ложного статуса Linked нет.
13. Проверить all-day EKEvent: начало выбранного дня, конец следующего календарного дня (не +86400 при DST), isAllDay=true, URL на прежний task UUID, без дополнительных alerts. Перенос дня и изменение day→time→day обновляют **то же** связанное событие без дублей. Time-событие длится 15 минут. Изменения напрямую в Calendar не перепланируют Nudge.
14. Проверить текущие повторы/31-е/недели/дни недели и AlarmKit: Stop выполняет экземпляр и ставит следующий, галочка/Done завершает всю серию и отменяет сигналы. Actions останавливает текущий сигнал с безопасным отложением; Snooze не переносит исходный срок/Calendar. Связанные Calendar daily/weekly/monthly правила сохраняются; минуты/часы представлены только исходным событием с пояснением.
15. Отказ Calendar permissions/недоступный календарь/удалённое или перенесённое событие/ошибка сохранения не должны удалить задачу или работающий AlarmKit-сигнал. Retry учитывает last-written и desired anchors после частичного сбоя; неоднозначный owner-marker не даёт менять чужие события. Не создавать «новую копию на всякий случай».

## Производительность и сбои

16. В OSLog категории LocalInference/VoiceTiming измерить cold load, повторный разбор без выгрузки, время первого токена и общее время, resident_mb. Записать число секунд и реальную память в отчёт, а не объявлять целевые 2–3 секунды достигнутыми. Логи не содержат полные фразы/транскрипции. Сохранить только безопасные стадии/ошибки; не публиковать личный source text.
17. Проверить несколько разборов подряд, отмену, low-memory warning, нагрев и возврат UI. Контекст2048, prompt≤1536, выход≤512 токенов, batch64, threads4, один native actor. Тайм-бюджет60с кооперативный; один нативный вызов/загрузка могут закончиться позже. iOS может завершить процесс при jetsam; гарантии перехвата системной нехватки RAM нет. После закрытия экрана модель выгружается, внутри одного экрана повторные разборы используют кеш.
18. Если относительная дата успела стать прошлой во время долгого разбора/проверки результата, Create должен потребовать будущую дату, не сдвигать её скрыто.
19. Повреждённая/обрезанная модель не становится Ready, предлагается удалить/скачать. Ошибка native load или JSON не заменяется фиктивным успешным inference: доступен явный rule-based/ручной сценарий.

## Сборка и происхождение

[llama-runtime-research.md](llama-runtime-research.md) содержит закреплённые версии, SHA256, исходники qwen35 и особенности no-thinking шаблона. `bash scripts/build-llama.sh` строит dynamic XCFramework для Device+Simulator из проверенного архива с закреплённым CMake4.1.3. Metal Toolchain при необходимости устанавливается штатно через Xcode; версия связана с выбранным Xcode. В runtime используется Metal на устройстве и CPU в Simulator, без второго inference engine. IPA содержит только runtime, notices и приложение/виджет — не GGUF. Нет Python/Ollama/Cloud API.

CI запускает Release Simulator/Device, unit-тесты без скачивания GGUF, проверяет framework/embed/версию0.6.0 build1, ресурсы, URL/privacy и отсутствие *.gguf в .app. По просьбе пользователя агент **не ожидает и не опрашивает пайплайн** после открытия PR. До фактического результата CI сборка не объявляется успешной. Sideloadly должен подписать app, embedded llama.framework и Widget Extension; unsigned CI не является проверкой подписи или установки на iPhone.

## Patch 0.6.0.2 — interpretation diagnostics

Install over 0.6.0.1; keep tasks and the already verified 579,615,840-byte model. Settings must show 0.6.0.2. Do not delete the database or re-download a ready model.

1. In Settings → Offline language model → Developer diagnostics select **Deterministic (greedy)**. Return to voice capture and finish a request. No cloud parsing or automatic fallback should occur after a local-model error.
2. Test the eight phrases below. Inspect title, day/time precision, alarm, repetition and Calendar before creating anything:
   - «Поставь будильник на 8 вечера» — title can be «Будильник», nearest future 20:00, alarm on.
   - «Напомни мне завтра купить молока в 10 утра» — tomorrow 10:00.
   - «Напомни мне завтра в 10 утра купить хлеб» — tomorrow 10:00, concise title.
   - «Сходить в магазин» — no deadline, alarm or Calendar.
   - «Через 45 минут проверить духовку» — relative 45 minutes, alarm on.
   - «Каждый вторник в 18:00 поливать цветы» — weekly Tuesday 18:00.
   - «3 декабря купить молока» — December 3 of this year, all-day, no alarm; an already past day must be rejected.
   - «Завтра купить хлеб, но без будильника» — tomorrow all-day, alarm off.
3. For each request, return to **Developer diagnostics**. Record engine, stage, error code/reason, cold load, prefill, first-token, generation, total, JSON decode/validation, input/output token counts, sampled resident MB and termination/native status. `load=0` means reused model; unavailable metrics are never invented.
4. Tap **Show last generated JSON** to inspect the actual output, then **Copy diagnostic report** → confirm **Copy report including JSON**. The report can contain private task text; review it before sharing. Only the latest request is retained in process memory; restart/clear removes it. Copying intentionally writes it to the system clipboard, which has its own lifecycle.
5. Repeat the same phrases with **Temperature 0.6 (comparison)**, keeping all other settings unchanged. Collect at least three runs per mode, cold versus warm separately. This isolates sampler behavior within the new prompt/contract; comparison with 0.6.0.1 changes prompt/contract too and cannot isolate a single cause.
6. Verify that a detected temporal omission is reported instead of creating a plain task. Retry or explicitly select manual/rule-based entry; manual parameter edits must remain intact. Check unknown repeat/invalid date/missing time errors and cancellation/backgrounding.
7. Clear diagnostics, reopen Settings and confirm JSON disappeared. Do not expect reports after process termination or iOS jetsam; an iOS memory warning is reportable only while the process survives.

These are physical acceptance steps, not completed tests. CI uses fixed model outputs; it does not download the GGUF or establish Qwen accuracy, latency, vibration or memory safety on iPhone.

## Patch 0.6.0.3 — derived fields and attempt identity

Install 0.6.0.3 over the previous version, retaining the existing downloaded model and tasks. No re-download, Speech resource changes or database reset is required.

1. Repeat the ten phrases in the task brief, especially both word orders of tomorrow/10:00, Tuesday 14:00, Monday 08:00 and every five minutes. Review the title, exact/day-only date, alarm and repeat before Create. A simple task must not acquire a date; a numbered calendar day must not acquire midnight or monthly recurrence. A rejected generation is not a successful extraction.
2. Compare Monday and Tuesday carefully: Foundation uses Sunday=1, Monday=2, Tuesday=3. A Sunday array for spoken Monday must be rejected, never silently remapped. Test Monday+Thursday, after today's clock has already passed, and inspect the nearest selected future date.
3. Legacy `temporal:day` plus a correctly spoken clock may normalize to time. Missing weekly unit/interval may be inferred only from explicit selected weekdays. Inspect `normalizations` in diagnostics. An invented `alarm:false`, wrong weekday, impossible date, past explicit date, unknown repeat or ambiguous request must still require correction.
4. Exercise every five minutes, two hours, daily, every three days, weekly, monthly and the fifth of every month. Check the first occurrence and subsequent occurrence after system Stop. Do not expect unattended arbitrary background recurrence beyond existing AlarmKit guarantees.
5. From a failed request, edit the source and tap Analyze text again; then edit the source after a success and repeat. Rapid double taps should start one analysis. During an analysis edit a field or change/cancel the source: the old response must not overwrite those edits. Continue Dictation must still append to the complete edited source. New task remains a direct manual form with no LLM call.
6. In Settings expand Developer diagnostics: verify a **new attempt ID**, start/end time, status (`running/success/failed/cancelled`), final stage, prompt version and sampler. Cancel before JSON: the new attempt must have no JSON rather than exposing a previous output. Record an observed memory warning only for an active analysis; do not infer OOM from an unrelated warning or from a generic decoder failure.
7. Open Show last generated JSON: it now pushes a snapshot onto Settings' existing navigation stack instead of presenting a sheet from a lazy Form section. Scroll, select and copy a long JSON. Back must return to the same Settings; Settings must remain open. The visible snapshot and copied JSON must retain the selected attempt's ID even if another attempt finishes. Copy diagnostic report also captures the selected report before confirmation. This navigation behavior still needs physical verification.
8. Check the displayed token metrics against the actual installed prompt. The final prompt measured **552 tokens**, empty ChatML/context **609**, reserve **927** with fixed `ru_RU/Europe/Moscow` test context. Actual context can change the count; the full prompt is always tokenized. Test a long source and one beyond 1536 input tokens: reject it with the length message and retain the whole transcription, including its ending. No silent truncation. Output/context limits remain 512/2048.
9. Recheck AlarmKit Stop/Actions/Snooze, recurring completion, Calendar all-day/timed updates, widgets, saved settings and upgrade data retention. Device inference speed/memory and the nested-screen lifecycle cannot be established by the Mac CPU experiment or CI.

Known limitation: Qwen can still return invented fields. Fixed-response tests prove normalization/validation behavior, not model accuracy. The Mac native-GGUF experiment found rejected generations even for a simple undated phrase; use the explicit manual/rule-based action on an error, and retain the report for the next quality iteration.

## Patch 0.6.0.4 — durable history and memory pressure

Install over 0.6.0.3. Keep the existing Qwen GGUF, Speech resources, tasks and calendars. Settings must show 0.6.0.4. Model/runtime/prompt, context 2048, input 1536, batch/microbatch 64, Metal offload and greedy remain unchanged.

1. With detailed diagnostics **off**, dictate «Сходить в магазин». Inspect the attempt ID/status, source byte count, total request time and native timings. Developer diagnostics → Attempt history must show one row per interpretation, with no persisted source or JSON. The latest live JSON may still be explicitly viewed/copied from memory.
2. Edit the source to «Сходить в магазин в 20:00 каждую среду» and tap Analyze text again. A new attempt ID must appear immediately, including when you cancel before generation. On success check Wednesday=4, nearest future 20:00, Alarm, Calendar and title. Old parameters must not survive merely because a previous attempt/manual edit set tracking flags.
3. Edit title/date/alarm/repetition/Calendar manually, then Analyze again. Confirm the replacement dialog: only a successful result replaces all reviewed fields; errors retain them. Cancel the dialog to keep the current review. Parameter controls are disabled during inference; editing the source cancels the current attempt, retaining the complete text. Repeated rapid taps must not queue duplicate requests.
4. Exercise failure → source correction → success, success → source correction → success, continued dictation, cancellation, closing Settings/voice capture and background/foreground. Check that the progress indicator does not remain stuck. No inference may start from the + manual form, per character or after backgrounding on its own.
5. Open history after restarting Nudge. Completed attempts survive. A previously saved running attempt from another process becomes cancelled with `process_interrupted` (detection time, not a known actual termination time). Inspect a selected report/JSON; it must stay a snapshot while other attempts finish. Copy one report only after the privacy warning.
6. Enable detailed diagnostics through confirmation, perform a synthetic test request and inspect/export its source/JSON. Export history → Prepare export → Share diagnostic export creates a protected local JSONL snapshot; review it before choosing where to share it. No network upload occurs automatically. Disable detailed mode and wait for I/O to finish: saved private payloads and prepared exports must be removed. New records remain technical. Explicit external copies/clipboard contents are outside that cleanup.
7. Clear history during or just after an attempt; old callbacks must not resurrect cleared rows. A new request after Clear must still be recorded. Test the 24-hour/100-row window. Expiry is enforced on history access/write, not by an undocumented background timer while Nudge is suspended. Very large detailed records fall back to technical metadata instead of growing an unbounded file.
8. Repeatedly analyse while switching apps, then inspect `before_load`, `after_weights_load`, `after_context_ready`, `before_prefill`, `after_prefill`, generation samples, warnings and `after_unload`. Compare cold versus warm load time, `model_retained`, RSS, physical footprint and available-app bytes. These are distinct sampled values; no Metal-allocation or exact peak measurement is claimed.
9. If a real memory warning occurs, retain the attempt report. An existing generation may complete; the model is then released. A warning during loading prevents starting a fresh context allocation. On a physical device, zero current `os_proc_available_memory` after a warning causes a controlled exit at the next safe checkpoint. User cancellation/backgrounding must never trigger automatic retry. An idle warning may release the cached model without changing a previous success into an error.
10. There is intentionally **no automatic memory retry** in this patch. After a controlled failure use the explicit Retry/Analyze action or Rule-based parsing. Verify unchanged transcription and manual parameters, exactly one output per accepted attempt, and no overlapping native contexts.
11. Recheck AlarmKit Stop/Actions/Snooze, recurring completion, Calendar, widgets, saved sound settings and migration retention. These features were not redesigned.

Physical memory pressure, Metal cleanup latency, iOS jetsam and OS suspension cannot be proven by unit tests. Do not mark the checklist passed without an iPhone 13 run. A killed process may leave a running row if the final write did not finish; atomic writes preserve completed snapshots, and recovery labels an interrupted row rather than inventing a final result.

## Patch 0.6.0.5 — zero placeholders and spoken weekdays

Install over 0.6.0.4 without deleting tasks or the ready GGUF. Settings must show 0.6.0.5. Model, runtime, greedy sampler, input limit 1536/context 2048 and native resource lifecycle are unchanged. No memory retry was added.

The observed zero-padded undated JSON and wrong weekday arrays are generation errors. Validation correctly rejected the former; this patch prevents those field families when the existing parser confidently identifies an ordinary action without time. Legacy all-zero padding can be removed only for that narrow case, with `undated_zero_placeholders_removed`. Real today, midnight, relative intervals, quantities, recurrence and ambiguous phrases do not qualify. Nonzero invented dates still fail.

Unambiguous spoken recurring weekdays can correct model arrays using Foundation/EventKit Sunday=1 through Saturday=7. This changes neither stored rules nor numbering. Disjunctions, ordinal weekdays and conflicting recurrence units require clarification. Swift derives the first future occurrence from the complete selected-day set; unspoken weekly start offsets are removed. A named numeric calendar date excludes competing dayOffset/weekday generation when source evidence is confident. Invalid dates and unsupported combinations remain errors.

Prompt `derived-time-v4-zero-weekdays` adds no-zero/no-invented-now instructions, the explicit Russian weekday map and Thursday/Friday/Sunday examples. The compact wire contract stays compatible; generated GBNF uses bounded numeric fields, omits nulls and excludes incompatible field families only with positive source evidence. Unfamiliar expressions stay unconstrained and are validated. This is constrained model extraction, not a claim of independent Qwen accuracy or a silent rule-based fallback. Conservative title cleanup requires agreement with existing source-span extraction.

Real GGUF tokenizer measurement: 758 system tokens; 815 tokens for empty-text ChatML plus fixed date/zone/locale; 721 tokens remain under the 1536 input cap in that fixture. Actual reserve depends on context/text tokenization. Boundary probe accepts 1536 and rejects 1537; no truncation or context increase. Reproduce with `scripts/check-llm-token-budget.swift` and the verified GGUF as described in the runtime research document.

Diagnostics preserve the original JSON and attempt ID, including validation failures, according to existing detailed-logging consent. Technical normalization codes and an optional grammar profile are retained without private text. Old 0.6.0.4 history entries remain decodable. Memory policy, history storage and SwiftUI request ownership are preserved; regression checks cover explicit reanalysis replacing/removing parameters, failure preserving manual fields, unique IDs and stale-result cancellation. No additional reproducible memory/UI lifecycle defect was established in this patch.

Physical acceptance (fixed context is used only in automated/native research):

1. Repeat “Сходить в магазин”: no date, alarm, calendar or recurrence. Inspect original JSON, grammar profile and any normalization codes.
2. Compare “Напомни мне завтра купить молока в 10 утра” and “Напомни завтра в 10 утра купить хлеб”: tomorrow 10:00, concise title, alarm on. Check title wording before Create.
3. Try “Поставь будильник на 8 вечера”, “Через 45 минут проверить духовку”, “Каждые 5 минут проверять прибор”, and “3 декабря купить молока”: nearest future clock / elapsed interval / existing minute-repeat semantics / day-only calendar event respectively.
4. Exercise each weekday, especially Thursday=5, Friday=6, Sunday=1, and Monday plus Friday. Verify first future date and stored rule, with no invented start day. Existing repeat AlarmKit guarantees remain unchanged.
5. Say “сегодня в 00:00”, “в полночь”, “через ноль минут”, an impossible date, and an ambiguous weekday rule. Genuine zero hour must not be erased; past/impossible/ambiguous results must not silently become successful undated tasks.
6. Analyze a plain task, edit its source to add tomorrow 10:00, explicitly analyze again and confirm replacement. Then remove all time/repeat words and analyze again: old parameters disappear. On failure, text and manual fields remain; each attempt has its own report and original JSON when detailed logging is enabled.
7. Check explicit “без будильника” and “не добавляй в календарь”, offline operation, repeated requests, memory-warning diagnostics, and unchanged existing tasks/widgets/Snooze/Calendar.

Local validation uses a Swift 6 strict-concurrency CLI adapter for 35 production interpreter/history test methods because this Mac has CommandLineTools, not the required iOS SDK/XCTest. It does not replace full Actions tests, migration/device builds or physical microphone/AlarmKit tests. Real pinned-GGUF CPU research on Mac is recorded separately from iPhone quality/performance; changing GPU layers in the research harness does not change the shipped Metal configuration.

Real GGUF experiment on Intel Mac CPU (same pinned model/runtime, greedy, fixed 2026-12-01 12:00 Europe/Moscow): baseline accepted 7/10 commands. The first patched sweep accepted 9/10; the remaining named-date case first mixed dayOffset with month/day, then omitted month after that conflicting field was excluded. Requiring both named-date components produced the correct `{"title":"Купить молока","month":12,"day":3}` in a targeted follow-up. This is a staged 10-command experiment plus targeted regression, not a second complete final sweep or an iPhone benchmark. The model still wrote “Купить хлеба” for “купить хлеб”; accepting structurally valid results does not prove exact title fidelity. Research logs and GGUF remain in ignored build storage, outside Git and IPA.

## Patch 0.6.0.6 — clock spacing, required time and action fidelity

Install over 0.6.0.5, retaining tasks, Speech resources and installed GGUF. Settings must show 0.6.0.6 (app/widget build 6). No model, llama.cpp, Metal, context, prompt or flat JSON contract changes are needed.

Confirmed defects and bounded fixes:

- Clock notation from Speech such as `в 12: 0 0` did not match the existing time parser, so grammar/validation evidence differed from the intended clock. A shared deterministic function repairs valid hour/two-digit-minute spacing after `в`/`на` or in an isolated clock input. It leaves identifiers, invalid ranges, extra digits, one-digit ambiguous minutes and relative expressions untouched. Original editable source is preserved; only the interpretation input is normalized, consistently for LLM, source evidence, GBNF and validation. Rule-based fallback uses the same repair. Diagnostics retain the non-private code `transcript_clock_spacing_normalized`; no additional private text is logged.
- Source evidence removed only the first recurring weekday, leaving `и пятницу` in the action. Negative alarm/Calendar clauses also remained in the action. Those residuals, plus the infinitive confidence check missing reflexive verbs such as `заниматься`, sent otherwise clear commands to the free profile. The existing parser now receives the complete selected-day clause and explicit negative preference clause removed for evidence extraction only; preference validation still reads the full normalized source. No recurrence parser/runtime is replaced.
- Clock keys were optional even in a clock grammar. With positive unambiguous parser evidence for clock time, GBNF now requires hour and minute, even when action confidence leaves the profile free, and excludes relativeMinutes. Real relative expressions/conflicting sources do not get this clock-only restriction. Legacy/mock JSON missing the time is rejected, not assigned an arbitrary default. Selected-day results additionally compare local hour/minute against source evidence; future dates still come from the existing Swift recurrence code.
- Explicit selected weekdays exclude monthly day generation regardless of action confidence. A stray monthDay in legacy/model JSON is removed only for an unambiguous weekday rule without a monthly request; incompatible monthly rules remain errors. Foundation numbering is unchanged (Sunday 1, Monday 2, Friday 6). Technical code: `weekly_unspoken_month_day_removed`.
- A confidently extracted source action, without unresolved parser warnings/temporal leftovers/quoted text, takes precedence over a different generated title. This preserves `Заниматься спортом` instead of `Заносить спорт` without semantic similarity inference. Technical code: `action_preserved_from_source_spans`. When confidence is absent, no arbitrary title correction is made.

The original generated JSON is retained under existing detailed-logging consent even when normalization or validation fails. New technical normalization codes are storage-safe without exposing user text. Attempt IDs, 24-hour/100-entry history, cancellation/reanalysis ownership and memory policy are unchanged. No automatic retry is added. Reanalysis replacement/removal/failure and stale-result tests remain part of the regression checks.

Physical acceptance on iPhone 13:

1. `Сходить в магазин` → undated task, no alarm/calendar/repeat.
2. `Напомни завтра в 12: 0 0 позвонить Кире` and the same phrase with `12:00` → identical tomorrow 12:00 proposal; original source remains editable and spacing normalization is diagnosed only for the first input.
3. Try `9: 3 0`, `12 : 00`, `14 : 05` in a clock phrase. Do not repair numbered identifiers or invalid `25:00` / `12:99` silently.
4. `Каждое воскресенье в 12:00 позвонить маме` → Sunday=1, 12:00, next future occurrence.
5. `Каждый понедельник и пятницу в 09:00 заниматься спортом` → exact action, [2,6], 09:00, no monthDay or invented starting day.
6. `Завтра в 10 утра купить хлеб без будильника` → tomorrow 10:00 retained, alarm off. Verify source time is not erased by explicit opt-out.
7. `Каждую пятницу в 20:00 поливать цветы`, `Через 45 минут проверить духовку`, `Каждые 5 минут проверять прибор` → existing weekday/elapsed/interval semantics, no extra signal registrations.
8. Impossible dates, zero intervals, two conflicting clocks, and mixed absolute/relative intent must not create an incorrect reminder. Missing/wrong clock JSON must produce a visible validation error.
9. Explicitly analyze corrected source, then remove its time/repeat words and analyze again; confirm replacement/removal, failure preserving manual edits, unique attempt IDs and matching original JSON.
10. Check existing tasks, Calendar links, AlarmKit Stop/Actions/Snooze, widgets, offline behavior and diagnostic history after restart. Unit/native CPU tests do not prove physical alarm delivery, Metal memory behavior or microphone correctness.

Validation evidence: 39 interpreter/editing/history test methods passed through the production-core Swift 6 strict-concurrency CLI adapter. New tests include repaired and rejected spacing forms, normalized native input versus original editable source, raw JSON and storage-safe diagnostic codes, Sunday/multiple-day first future occurrence including passed clock times, exact extracted action, explicit opt-out retaining time, missing/wrong recurring clocks, a free grammar profile with required clock evidence, and real absolute/relative conflicts even when a model omits one clause. Existing invalid-date/zero-interval, reanalysis replacement/removal, failure preservation, history privacy and cancellation tests remain passing. Local CommandLineTools cannot replace full iOS XCTest or app/widget builds in Actions.

Real pinned GGUF, greedy, Intel Mac CPU research with fixed 2026-12-01 12:00 Europe/Moscow context: all nine commands in steps 1–7 produced accepted drafts with the expected title/time/weekday/opt-out fields in this run. Both spaced and normal clock phrases gave the same tomorrow 12:00 result. Some titles still required the bounded source-span correction; this is validation of the combined extraction path, not proof that Qwen alone became accurate. The native harness changes GPU layers only for the Mac CPU experiment; shipped Metal parameters/runtime/model are untouched. No iPhone performance, memory or alarm-delivery success is inferred from this run. Research logs and GGUF stay outside Git and IPA.
