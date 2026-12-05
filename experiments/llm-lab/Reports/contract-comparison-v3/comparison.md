# LLM Lab v3: измеренное улучшение и новые риски

Исходники генерации заморожены в **d5c5165720f35491f233b4be50ce8f27f12b4e6a** до первого native-ответа. Исходная версия v2 воспроизводится в отдельном worktree на **2e0c0de6c2d1a097d8a9cd3ed7117c69307d2b75**. Последующие изменения касаются только анализа/документации. PR #8 остаётся открытым, приложение 0.6.0.6 и production Flat не переключены.

## Протокол и воспроизводимость

Завершены семь последовательных native-блоков: исходный smoke8 для Typed/Spans, независимый held-out16 для всех трёх и полный regression51 для Typed/Spans. Всего **166 записей попыток, 165 реальных runtime-вызовов, 163 завершённые генерации, две частичные генерации с timeout и одна запись без вызова модели**. Повторов после ошибок не было. Flat исходного smoke взят из опубликованного v2 и не представлен как новый inference. Полный native51 для Flat не запускался. Повторные восемь smoke-кейсов внутри regression дают побайтно одинаковый JSON 8/8 у каждой новой реализации; попытки сохранены отдельно, не объединены в независимые наблюдения.

Qwen_Qwen3.5-0.8B-Q4_K_M.gguf revision f36b1ea49a332ede8fe5f389bbf5b3575ef71f48, SHA256 fb044e93939a70469c905781334f5de1e6c8b608ced6cbc8c9249bd4127d9526; llama.cpp ba16f3f8c9ba560657c211d507039c3856d38d05. Intel Mac CPU-only, greedy, четыре потока, ChatML/non-thinking, context2048/input1536/output512, batch/microbatch64, production deadline60s. Компиляция и проверка SHA вне inference; модели не запускались параллельно. Фиксированный порядок/температура CPU остаются ограничением, это не замер iPhone Metal.

Каждый каталог native содержит неизменённый `results.jsonl`, `dataset.json`, `build-info.json` и точные `Requests/*.json` (system/user/GBNF), сохранённые до inference. Манифесты всех семи блоков имеют чистые compiled inputs и замороженный SHA; source hashes, prompt/grammar hashes, контексты/эталоны и runtime metrics доступны по каждой строке. Старые 29 опубликованных файлов v1/v2 проверены на побайтную неизменность. Старые exact requests восстановлены без inference из закреплённого worktree; происхождение явно помечено. Неизвестные исторические метрики остаются null.

Held-out: восемь корректных и восемь ошибочных команд сформированы независимо до просмотра промптов, SHA256 датасета `2c4eb4c6438279eec41ddab395d80e90ac2de71bc4fa4fabf54bbf48bddf37f3`. Реализатор увидел фразы только после заморозки кода; результаты не использованы для настройки v3. Исходные 51 эталон не менялись.

## Изменения реализации

Typed v3: восемь контрастных примеров; source-aware ветки расписания исключают `none` при надёжном временном признаке, требуют сказанные классы условий и допускают reject. Неназванные alarm/calendar запрещены, явные настройки ограничены их значением. Модель продолжает извлекать title, значения времени/даты/интервала и символические weekdays. Строгий enum decoder сохранён. До заморозки воспроизводимо усилены проверки нулевого интервала, нескольких условий и неизвестных временных выражений. Это не вычисление целого правильного JSON в грамматике.

Spans v3: семь примеров; непустые строки, исключение отсутствующих ролей, ограниченные точные кандидаты temporal/preference из источника, свободное непустое значение для неизвестных конструкций со строгим grounding. Нет перебора всех подстрок и автоматического извлечения действия. Не расширяли календарный парсер после получения native-ответов. Проверяются Unicode/UTF16, ё/е, пробелы, Apple Speech, перекрытия, повторные фрагменты и разорванное действие.

Production-compatible исходники: `Sources/Contracts/TypedScheduleContract.swift` (226 строк), `TemporalSpansContract.swift` (227), новый `SourceGrammarHints.swift` (85). Неизменные общие `ContractCore.swift` (186) и `FlatContract.swift` (23), настоящие ReminderDraft/RecurrenceRule/TaskDateRules из Nudge. Контрактные файлы всего747 строк против599 в v2, +148. Это ориентир сопровождения, не KPI качества; добавлены лексические ветви/regex, требующие регрессий. Foundation-only, Swift6 strict concurrency, без сервисов сохранения и iOS-only framework dependencies. Подключение этих готовых файлов к будущему iPhone target не требует переписывания resolver; в shipping target они не добавлены.

Инфраструктура: `RequestCapture.swift`, `GrammarValidation.swift`, Main/Report/build manifest, `run-v3.py`, `compare.py`, `analyze-v3.py`, тесты генерации/отчётов, независимые heldout catalog/fixtures и CI. Production Flat prompt/GBNF/decoder/runtime, модель, UI, версия и общие domain source не изменены.

## Исходный smoke: история версий

| Метрика | Flat (сохранён v2) | Typed v2 | Typed v3 | Spans v2 | Spans v3 |
|---|---:|---:|---:|---:|---:|
| PASS |8|0|2|0|6|
| FALSE_REJECTION |0|8|0|8|2|
| WRONG_ACCEPTANCE |0|0|6|0|0|
| UNEXPECTED_SUCCESS / RUNTIME_FAILURE |0|0|0|0|0|
| Среднее inference, с |22.187|11.189|21.797|17.956|16.148|
| Медиана, с |23.619|11.263|22.559|18.164|17.024|
| p95, с |24.890|15.147|28.597|20.891|17.690|
| System tokens |758|254|556|242|439|
| Полные input tokens, среднее |828.25|324.25|626.25|312.25|509.25|
| Output tokens, среднее |42.75|29.625|51.875|59.625|37.625|

Все40 сравниваемых smoke-ответов синтаксически и структурно валидны. Typed: PASS+2, FR−8, WA+6; два старых дефекта исправлены полностью, шесть переходов отказ→неправильное принятие считаются **REGRESSED**. Spans: PASS+6, FR−6, WA без изменения; шесть улучшений и две неизменные ошибки. [Каждый переход, исходные JSON и дельты](analysis-final/smoke-versions/comparison.md), [машинные данные](analysis-final/smoke-versions/comparison.json).

Typed добавляет302 system tokens и22.25 output tokens, среднюю latency+10.608s, медиану+11.296s, p95+13.451s. Spans добавляет197 system tokens, уменьшает output на22, среднюю latency−1.809s, медиану−1.140s, p95−3.201s. Быстрые v2-отказы не означали быструю правильную задачу. Для корректных новых smoke-задач среднее Typed20.242s (n2), Spans16.435s (n6); популяции различаются. Для отклонённых Spans15.286s (n2).

Typed prompt1202→2471 UTF8 bytes (+1269), Spans1235→2101 (+866). Прежняя статическая GBNF Typed1652 bytes, Spans365; В smoke GBNF mean/max Typed1554.75/1598 bytes, Spans299.625/424; подготовка10.553/11.538ms. GBNF передаётся отдельно и не считается system tokens. Точные прежние/новые строки и размеры доступны в requests/history, токены измерены реальным tokenizer. Swift decode/resolve/validate mean Typed1.880/10.491/0.053ms, Spans0.574/14.490/0.016ms; полное Swift12.424/15.077ms. Flat split resolver/validation недоступен, нули не подставлены.

## Независимый held-out16

| Метрика | flat-0.6.0.6 | spans-v3 | typed-v3 |
|---|---:|---:|---:|
| PASS | 3 | 3 | 1 |
| SAFE_REJECTION | 2 | 4 | 4 |
| FALSE_REJECTION | 7 | 9 | 0 |
| WRONG_ACCEPTANCE | 1 | 0 | 7 |
| UNEXPECTED_SUCCESS | 0 | 0 | 4 |
| RUNTIME_FAILURE | 3 | 0 | 0 |
| meanLatencyMS | 29612.009 | 17654.422 | 21251.425 |
| medianLatencyMS | 25099.818 | 18014.520 | 21465.587 |
| p95LatencyMS | 60446.067 | 22014.234 | 26952.130 |
| meanSuccessfulLatencyMS | 23561.725 | 15163.278 | 18064.577 |
| meanRejectedLatencyMS | 31691.953 | 18229.301 | 21283.083 |
| meanInputTokens | 830.800 | 512.250 | 629.250 |
| meanOutputTokens | 74.200 | 41.875 | 54.188 |
| meanPrefillMS | 13612.250 | 8453.120 | 10035.830 |
| meanGenerationMS | 15748.048 | 9092.452 | 11119.027 |
| meanFirstTokenMS | 13904.835 | 8641.420 | 10204.147 |
| meanEndToEndMS | 27812.542 | 17686.445 | 21283.556 |
| meanDecodeMS | 0.505 | 0.523 | 0.978 |
| meanResolveMS | н/д | 14.055 | 8.323 |
| meanValidationMS | н/д | 0.843 | 0.015 |
| coldLoads | 3 | 1 | 1 |
| warmCalls | 12 | 15 | 15 |
| rssBytesMaxSampledMiB | 758.668 | 806.539 | 755.637 |
| footprintBytesMaxSampledMiB | 224.016 | 208.039 | 207.191 |

Здесь время в ms, память в MiB; остальные показатели — токены/счётчики. Flat latency исключает одну запись без вызова runtime, включает два настоящих timeout. Cold/warm Flat3/12 из-за выгрузки после timeout; остальные блоки1 cold и остальные warm. RSS/footprint — максимумы дискретных samples, не непрерывный peak и не память iPhone.

Flat: две partial timeout-генерации (v01/v08), r07 остановлен source grammar preflight без native-вызова. Замороженный старый scorer классифицирует последний как RUNTIME_FAILURE, хотя причинно это конфликт до inference; не приписываем его движку/модели. WRONG_ACCEPTANCE v03 разобран ниже. На invalid8: Flat2SAFE,5FR с другим кодом отказа,1preflight; Typed4SAFE+4UNEXPECTED_SUCCESS; Spans4SAFE+4FR. FALSE_REJECTION включает отказ с неверной причиной на rejection oracle — строгая старая классификация сохранена.

Typed опасно принял r01 (31апреля→today), r02 (послезавтра24:10→tomorrow20:10), r04 (явная прошлая дата→today), r08 (последняя пятница→еженедельно). Ограничение структуры не гарантирует правильные значения, а женская форма «последнюю» не покрыта guard. Семь ошибок корректных команд в основном связаны с title. Spans сохранил безопасность на этом конечном наборе, но правильно обработал лишь3/8 корректных команд. [Все различия](analysis-final/heldout/comparison.md).

## Полный native regression51

| Метрика | spans-v3 | typed-v3 |
|---|---:|---:|
| PASS | 29 | 11 |
| SAFE_REJECTION | 8 | 6 |
| FALSE_REJECTION | 14 | 0 |
| WRONG_ACCEPTANCE | 0 | 30 |
| UNEXPECTED_SUCCESS | 0 | 4 |
| RUNTIME_FAILURE | 0 | 0 |
| meanLatencyMS | 15313.149 | 20800.276 |
| medianLatencyMS | 15441.436 | 20610.410 |
| p95LatencyMS | 19269.578 | 24420.831 |
| meanSuccessfulLatencyMS | 15265.790 | 19259.663 |
| meanRejectedLatencyMS | 15375.578 | 22270.499 |
| meanInputTokens | 508.922 | 625.922 |
| meanOutputTokens | 36.510 | 51.039 |
| meanPrefillMS | 7936.673 | 10266.725 |
| meanGenerationMS | 7333.746 | 10482.994 |
| meanFirstTokenMS | 8053.068 | 10395.586 |
| meanEndToEndMS | 15341.783 | 20829.859 |
| meanDecodeMS | 0.361 | 1.006 |
| meanResolveMS | 11.458 | 9.980 |
| meanValidationMS | 0.027 | 0.015 |
| coldLoads | 1 | 1 |
| warmCalls | 50 | 50 |
| rssBytesMaxSampledMiB | 807.809 | 753.645 |
| footprintBytesMaxSampledMiB | 214.355 | 217.516 |

Из41 корректной команды Typed правильно обработал11, остальные30 принял с неправильными полями; из10 invalid правильно отверг6, неправильно принял4. Spans правильно обработал29/41, отверг12 корректных; из10 invalid безопасно отверг8, ещё2 отказа имеют неверный код. Для Flat полного native51 нет, fixture нельзя подставлять вместо inference. [Все51 исходных результата и различия](analysis-final/native-regression/comparison.md).

## Причины: модель, Swift и наблюдаемый этап

Grounding exception указывает место обнаружения, а не автоматически виновника. Ручные доказательства записаны отдельно в [manual-annotations.json](manual-annotations.json).

- Typed v2 выбирал none8/8 и выдумывал alarm:false7/8. V3 smoke выбирает структурно подходящее расписание, не выдумывает настройки, но6/8 title неверны. Например воскресенье: теперь weekly/sunday12:00 вместо none, однако title содержит всю команду. Это модельное извлечение и недостаточная защита title, не decoder/schema failure.
- Spans v2 все8 отказов были до календарного parser. V3 smoke6 проходят grounding и завершаются PASS; два отказа сохраняются из-за actionText с полной командой/изменённым действием. В regression36/51 grounded,2/36 (5.56%,2/51=3.92%) помечены parserUnsupported: `Каждый второй понедельник` и `в10илив12`. Это корректно скопированные неподдерживаемые/неоднозначные выражения, оба SAFE_REJECTION, не ошибки календарного вычисления корректных задач. Heldout grounded7/16, unsupported0; smoke6/8, unsupported0. Grounded не доказывает правильность роли.
- **Swift grammar-preparation defect, heldout_v06 Spans:** regex `\s+раз\p{L}*`, предназначенный для «в N раз», захватывает глагол «разбирать». Для «Каждый четверг и субботу в19:15 разбирать архив» грамматика заставляет timeText=`19:15` вместо полного `в19:15`. Модель выдаёт верные action/repeat, grounding находит остаточное «в». Причина в SourceGrammarHints, хотя failureStage=grounding. Канонический полный span проходит тот же resolver. После первого native дефект не исправляли: нужен v4 с отдельным regression test.
- **Flat Swift title corruption, heldout_v03:** native raw title=`Заказать чертёж` (модель уже ошиблась); нормализация делает `Отправить чертёж без будильника и без календаря` (исправляет глагол, добавляет управляющие слова в title). Независимый canonical fixture с правильным raw title=`Отправить чертёж` воспроизводит ту же порчу. Поэтому есть доказанный Swift-introduced error на корректной фикстуре; native имеет смешанные причины, его нельзя целиком объявить порчей правильного ответа. Production контроль не исправлялся.
- Не выдаём normalization counters за causal corrections. Полные causal counts остаются null без ручного разбора каждого raw; отмеченные доказательства — отдельные наблюдения, не автоматически достроенная статистика.

## Примеры JSON до/после

Для «Каждое воскресенье в12:00 позвонить маме», полный исходник с пробелами сохранён в Requests:

```json
{"title":"Будильник","schedule":{"type":"none"},"alarm":false}
```

Typed v3 (неправильный title, правильная структура):

```json
{"title":"Каждое воскресенье в 12:00 позвонить маме","schedule":{"type":"weekly","days":["sunday"],"time":"12:00"}}
```

Spans v3 (PASS):

```json
{"actionText":"Позвонить маме","timeText":"в 12:00","repeatText":"Каждое воскресенье"}
```

Flat контроль использует прежний плоский JSON, например `{"title":"Позвонить маме","hour":12,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[1]}`. Последний пример иллюстрирует схему; точный native JSON остаётся в старом raw JSONL. Foundation weekdays сохранены: воскресенье1…суббота7.

## Детерминированные проверки и CI

Общие fixture51 для всех трёх: **41PASS+10SAFE_REJECTION**, без регрессий Flat. Strict decoder/negative/grounding/DST/Unicode/GBNF self-tests обязательны. Настоящий pinned llama grammar parser принял153 грамматики и отверг5 отрицательных контролей без GGUF. Python report/history tests:35 passed. Новые heldout canonical fixtures после native: Typed/Spans8PASS+8SAFE, Flat7PASS+8SAFE+1WA (доказанная compound-preference title corruption). Последнее исследовательское наблюдение не меняет обязательные старые эталоны/Flat fixtures.

Замороженный source SHA прошёл обе GitHub Actions jobs, Swift6 strict concurrency и arm64 iOS26 typecheck: [run47153793242](https://github.com/PavlovILYA/nudge/actions/runs/47153793242). Финальный HEAD должен отдельно пройти тот же workflow; ссылка публикуется в PR. Native качество экспериментальных контрактов не блокирует приложение; код/декодеры/детерминированные проверки блокируют. GGUF в обычном CI не скачивается.

## Запуск и дальнейшая рекомендация

```sh
cd experiments/llm-lab
./lab self-test
python3 -m unittest discover -p 'test_*.py'
./lab test --mode fixture --contract flat
./lab test --mode fixture --contract typed
./lab test --mode fixture --contract spans
python3 run-v3.py --help
python3 analyze-v3.py --output /new/unique/analysis-directory
./lab compare --history --saved /old/results.jsonl --saved /new/results.jsonl --output /new/unique/comparison
python3 check-ios.py
```

Каждый новый прогон/анализ создаёт новый каталог. [history.json](../history.json), [history.md](../history.md), immutable [entries](../entries/) содержат12 опубликованных записей v1/v2/v3 с exact request hashes, source/model/runtime pins, попытками/метриками и происхождением. Сравнение истории разрешает только проверенные contract/build различия, сохраняет их и отказывает при различии domain/model/runtime/scorer/context/oracles. Совпадающие ID с разными эталонами не сравниваются. Старые v2 воспроизводятся через worktree, большой Swift-код не продублирован.

**Рекомендация:** изучать Spans дальше как альтернативу: на полном51 выше корректность и в этих прогонах нет опасных принятий, но heldout3/8 корректных недостаточно для использования в приложении. Следующая версия должна сначала исправить доказанный grammar-boundary defect и action extraction, затем получить новый sealed heldout. Typed доказал пользу source-aware структуры, но принятие неправильных date/title/ordinal recurrence делает его сейчас рискованнее; нужна отдельная v4-гипотеза grounding значений и действия. Эти данные не доказывают превосходство архитектуры вообще: маленькая Qwen, ограниченный parser, source grammar и prompt существенно влияют. Flat выигрывает исходный smoke, тоже имеет слабости на независимом наборе. Приложение остаётся на прежнем Flat; автоматического fallback нет.
