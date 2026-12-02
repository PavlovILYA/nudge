import Foundation
import XCTest
@testable import Nudge

final class LocalLLMTests: XCTestCase {
    private func context(now: String = "2026-12-01T09:00:00Z", zone: String = "Europe/Moscow", calendarEnabled: Bool = true) -> InterpretationContext {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: zone)!
        return InterpretationContext(now: ISO8601DateFormatter().date(from: now)!, calendar: cal, timeZone: cal.timeZone, locale: Locale(identifier: "ru_RU"), calendarEnabled: calendarEnabled, calendarID: "selected")
    }
    private func reply(_ changes: [String: Any] = [:]) throws -> String {
        var object: [String: Any] = Dictionary(uniqueKeysWithValues: LLMReminderIntent.Key.allCases.map { ($0.rawValue, NSNull()) })
        object["title"] = "Купить молока"; object["temporal"] = "none"; object["weekdays"] = [Int](); object["issues"] = [String]()
        changes.forEach { object[$0.key] = $0.value }
        return String(decoding: try JSONSerialization.data(withJSONObject: object), as: UTF8.self)
    }
    private func interpret(_ changes: [String: Any] = [:], context: InterpretationContext? = nil) async throws -> ReminderDraft {
        let json = try reply(changes)
        return try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: "Полный исходный запрос" + (changes["repeatUnit"] != nil ? " повторять" : "") + ((changes["alarm"] as? Bool) == false ? " без будильника" : (changes["alarm"] as? Bool) == true ? " включи будильник" : "") + ((changes["calendar"] as? Bool) == false ? " без календаря" : (changes["calendar"] as? Bool) == true ? " добавь в календарь" : ""), context: context ?? self.context())
    }
    func test606OnlyUnambiguousClockSpacingIsNormalized() {
        for (input,expected) in [
            ("12: 0 0","12:00"), ("12 : 00","12:00"), ("9: 3 0","9:30"), ("14 : 05","14:05"),
            ("Напомни завтра в 12: 0 0 позвонить Кире","Напомни завтра в 12:00 позвонить Кире"),
            ("Завтра в 9: 3 0 позвонить маме","Завтра в 9:30 позвонить маме")
        ] { XCTAssertEqual(RuleBasedInterpreter.normalizedTranscript(input),expected) }
        for input in ["Код 12 : 00", "ID12: 0 0", "abc/12 : 00", "версия 1.12 : 00", "в 25: 0 0 позвонить", "в 12: 9 9 позвонить", "в 12: 0 0 7 позвонить", "через 12 : 00 минут", "в 9: 3 позвонить", "в 12:00: 12", "в 12:00abc"] {
            XCTAssertEqual(RuleBasedInterpreter.normalizedTranscript(input),input)
        }
    }

    func test606ClockSpacingUsesOneNormalizedInputAndPreservesOriginal() async throws {
        let source = "Напомни завтра в 12: 0 0 позвонить Кире"
        let raw = #"{"title":"Позвонить Кире","dayOffset":1,"hour":12}"#
        let capture = DiagnosticCapture()
        let interpreter = LocalLLMInterpreter(run:{_,user,grammar in
            let object = try JSONSerialization.jsonObject(with:Data(user.utf8)) as! [String:String]
            XCTAssertEqual(object["text"],"Напомни завтра в 12:00 позвонить Кире")
            XCTAssertFalse(grammar.components(separatedBy:"\n")[0].contains("relativeMinutes"))
            return LLMGeneration(text:raw)
        },publish:{await capture.record($0)})
        let draft = try await interpreter.interpret(text:source,context:context())
        XCTAssertEqual(draft.sourceText,source); XCTAssertEqual(draft.title,"Позвонить Кире")
        XCTAssertEqual(draft.date,ISO8601DateFormatter().date(from:"2026-12-02T09:00:00Z")); XCTAssertTrue(draft.alarmEnabled)
        let last = await capture.last
        XCTAssertEqual(last?.json,raw)
        XCTAssertTrue(last?.forStorage(detailed:false).normalizations.contains("transcript_clock_spacing_normalized") == true)
        let fallback = try await RuleBasedInterpreter().interpret(text:source,context:context())
        XCTAssertEqual(fallback.sourceText,source); XCTAssertEqual(fallback.date,draft.date)
        XCTAssertEqual(fallback.title,draft.title)
    }

    func test606WeekdayAndOptOutEvidenceRetainsClockAndExactAction() async throws {
        let fixtures = [
            ("Каждое воскресенье в 12:00 позвонить маме", "Позвонить маме", #"{"title":"Звонить маме","hour":12,"repeatUnit":"weekdays","interval":1,"weekdays":[1]}"#, "2026-12-06T09:00:00Z"),
            ("Каждый понедельник и пятницу в 09:00 заниматься спортом", "Заниматься спортом", #"{"title":"Заносить спорт","hour":9,"weekdays":[2,6],"monthDay":1}"#, "2026-12-04T06:00:00Z"),
            ("Завтра в 10 утра купить хлеб без будильника", "Купить хлеб", #"{"title":"Купить хлеб","dayOffset":1,"hour":10,"alarm":false}"#, "2026-12-02T07:00:00Z")
        ]
        for (source,title,json,date) in fixtures {
            let evidence = try await LLMReminderIntent.sourceEvidence(source,context:context())
            XCTAssertEqual(evidence.title,title); XCTAssertEqual(evidence.datePrecision,.time)
            let grammar = try LocalLLMInterpreter.grammar(for:source,evidence:evidence)
            let root = grammar.components(separatedBy:"\n")[0]
            XCTAssertFalse(root.contains("ws hour)?")); XCTAssertTrue(root.contains("ws hour)"))
            XCTAssertFalse(root.contains("relativeMinutes")); XCTAssertFalse(root.contains("monthDay"))
            let draft = try await LocalLLMInterpreter {_,_,_ in json}.interpret(text:source,context:context())
            XCTAssertEqual(draft.title,title); XCTAssertEqual(draft.sourceText,source)
            XCTAssertEqual(draft.date,ISO8601DateFormatter().date(from:date))
            if source.contains("без") { XCTAssertFalse(draft.alarmEnabled) }
            else { XCTAssertTrue(draft.alarmEnabled); XCTAssertEqual(draft.recurrence?.weekdays,source.contains("воскресенье") ? [1] : [2,6]) }
        }
        for json in [
            #"{"title":"Позвонить маме","repeatUnit":"weekdays","interval":1,"weekdays":[1]}"#,
            #"{"title":"Позвонить маме","hour":13,"repeatUnit":"weekdays","interval":1,"weekdays":[1]}"#
        ] {
            do { _ = try await LocalLLMInterpreter {_,_,_ in json}.interpret(text:fixtures[0].0,context:context()); XCTFail("Missing or wrong spoken clock accepted") } catch { }
        }
        let sunday = try await LocalLLMInterpreter {_,_,_ in fixtures[0].2}.interpret(text:fixtures[0].0,context:context(now:"2026-12-06T10:00:00Z"))
        XCTAssertEqual(sunday.date,ISO8601DateFormatter().date(from:"2026-12-13T09:00:00Z"))
        let nextMonday = try await LocalLLMInterpreter {_,_,_ in fixtures[1].2}.interpret(text:fixtures[1].0,context:context(now:"2026-12-04T07:00:00Z"))
        XCTAssertEqual(nextMonday.date,ISO8601DateFormatter().date(from:"2026-12-07T06:00:00Z"))
        let weakTitle = "Купить 2 билета завтра в 09:00"
        let weakEvidence = try await LLMReminderIntent.sourceEvidence(weakTitle,context:context())
        let weakGrammar = try LocalLLMInterpreter.grammar(for:weakTitle,evidence:weakEvidence).components(separatedBy:"\n")[0]
        XCTAssertEqual(LocalLLMInterpreter.shape(for:weakTitle,evidence:weakEvidence),.free)
        XCTAssertTrue(weakGrammar.contains("ws hour)")); XCTAssertFalse(weakGrammar.contains("ws hour)?"))
        XCTAssertFalse(weakGrammar.contains("relativeMinutes"))
        let conflict = #"{"title":"Позвонить Кире","dayOffset":1,"hour":12,"relativeMinutes":12}"#
        do { _ = try await LocalLLMInterpreter {_,_,_ in conflict}.interpret(text:"Напомни завтра в 12:00 позвонить Кире",context:context()); XCTFail("Mixed absolute and relative fields accepted") } catch { }
    }

    func test606ConflictingSourceDoesNotSilentlyDropRelativeIntent() async throws {
        let source = "Напомни завтра в 12:00 через 45 минут позвонить Кире"
        let evidence = try await LLMReminderIntent.sourceEvidence(source,context:context())
        XCTAssertTrue(evidence.warnings.contains(.ambiguous))
        let grammar = try LocalLLMInterpreter.grammar(for:source,evidence:evidence).components(separatedBy:"\n")[0]
        XCTAssertTrue(grammar.contains("relativeMinutes"))
        let raw = #"{"title":"Позвонить Кире","dayOffset":1,"hour":12,"relativeMinutes":45}"#
        let capture = DiagnosticCapture()
        let interpreter = LocalLLMInterpreter(run:{_,_,_ in LLMGeneration(text:raw)},publish:{await capture.record($0)})
        do { _ = try await interpreter.interpret(text:source,context:context()); XCTFail("Contradiction accepted") } catch { }
        let dropped = #"{"title":"Позвонить Кире","dayOffset":1,"hour":12}"#
        do { _ = try await LocalLLMInterpreter {_,_,_ in dropped}.interpret(text:source,context:context()); XCTFail("Model silently dropped a real relative clause") } catch { }
        let report = await capture.last
        XCTAssertEqual(report?.json,raw); XCTAssertEqual(report?.status,.failed)
        XCTAssertEqual(report?.stage,.semanticValidation)
    }

    func test605ReportedZeroPlaceholdersBecomeOnlyAnUndatedTask() async throws {
        let raw = #"{"title":"Сходить в магазин","dayOffset":0,"hour":0,"relativeMinutes":0,"issues":[]}"#
        let capture = DiagnosticCapture()
        let interpreter = LocalLLMInterpreter(run: { _,_,_ in LLMGeneration(text: raw) }, publish: { await capture.record($0) })
        let draft = try await interpreter.interpret(text:"Сходить в магазин",context:context())
        XCTAssertEqual(draft.title,"Сходить в магазин"); XCTAssertNil(draft.date)
        XCTAssertEqual(draft.datePrecision,.none); XCTAssertFalse(draft.alarmEnabled)
        XCTAssertEqual(draft.calendarEnabled,false); XCTAssertNil(draft.recurrence)
        let last = await capture.last
        XCTAssertEqual(last?.json,raw)
        XCTAssertTrue(last?.normalizations.contains("undated_zero_placeholders_removed") == true)
        XCTAssertTrue(last?.forStorage(detailed:false).normalizations.contains("undated_zero_placeholders_removed") == true)
    }

    func test605FridayUsesSpokenFoundationDayRatherThanModelNumber() async throws {
        let raw = #"{"title":"Поливать цветы","dayOffset":0,"hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[5]}"#
        let draft = try await LocalLLMInterpreter { _,_,_ in raw }.interpret(text:"Каждую пятницу в 20:00 поливать цветы",context:context())
        XCTAssertEqual(draft.recurrence?.weekdays,[6]); XCTAssertEqual(draft.recurrence?.interval,1)
        XCTAssertEqual(draft.date,ISO8601DateFormatter().date(from:"2026-12-04T17:00:00Z"))
        XCTAssertEqual(draft.title,"Поливать цветы"); XCTAssertTrue(draft.alarmEnabled)
    }

    func test605EveryFoundationWeekdayAndSeveralDays() async throws {
        let days = [("воскресенье",1,6),("понедельник",2,7),("вторник",3,1),("среду",4,2),("четверг",5,3),("пятницу",6,4),("субботу",7,5)]
        for (name, value, decemberDay) in days {
            let prefix = [4,6,7].contains(value) ? "Каждую" : value == 1 ? "Каждое" : "Каждый"
            let text = "\(prefix) \(name) в 20:00 поливать цветы"
            let raw = try reply(["title":"Поливать цветы","temporal":"time","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[value == 1 ? 7 : value-1]])
            let draft = try await LocalLLMInterpreter { _,_,_ in raw }.interpret(text:text,context:context())
            XCTAssertEqual(draft.title,"Поливать цветы"); XCTAssertEqual(draft.recurrence?.weekdays,[value])
            XCTAssertEqual(draft.recurrence?.unit,.weekdays); XCTAssertEqual(draft.recurrence?.interval,1)
            let day = String(format:"2026-12-%02dT17:00:00Z",decemberDay)
            XCTAssertEqual(draft.date,ISO8601DateFormatter().date(from:day))
            let date = try XCTUnwrap(draft.date)
            XCTAssertEqual(try draft.recurrence?.next(after:date,anchor:date),date.addingTimeInterval(7*86400))
        }
        let raw = #"{"title":"Поливать цветы","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[1,5]}"#
        let several = try await LocalLLMInterpreter { _,_,_ in raw }.interpret(text:"Каждый понедельник и пятницу в 20:00 поливать цветы",context:context())
        XCTAssertEqual(several.recurrence?.weekdays,[2,6]); XCTAssertEqual(several.date,ISO8601DateFormatter().date(from:"2026-12-04T17:00:00Z"))
        // An identical array must mean Thursday, not be globally renumbered to Friday.
        let thursday = #"{"title":"Поливать цветы","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[5]}"#
        let exact = try await LocalLLMInterpreter { _,_,_ in thursday }.interpret(text:"Каждый четверг в 20:00 поливать цветы",context:context())
        XCTAssertEqual(exact.recurrence?.weekdays,[5])
    }

    func test605ActualZerosAreNotAbsentAndAmbiguitiesAreNotGuessed() async throws {
        for (text, json, expected) in [
            ("Завтра в 00:00 проверить прибор", #"{"title":"Проверить прибор","dayOffset":1,"hour":0,"minute":0}"#, "2026-12-01T21:00:00Z"),
            ("В полночь проверить прибор", #"{"title":"Проверить прибор","hour":0}"#, "2026-12-01T21:00:00Z"),
            ("В 00:00 проверить прибор", #"{"title":"Проверить прибор","hour":0}"#, "2026-12-01T21:00:00Z")
        ] {
            let draft = try await LocalLLMInterpreter { _,_,_ in json }.interpret(text:text,context:context())
            XCTAssertEqual(draft.date,ISO8601DateFormatter().date(from:expected)); XCTAssertTrue(draft.alarmEnabled)
        }
        let today = #"{"title":"Купить хлеб","dayOffset":0}"#
        let day = try await LocalLLMInterpreter { _,_,_ in today }.interpret(text:"Сегодня купить хлеб",context:context())
        XCTAssertEqual(day.datePrecision,.day); XCTAssertEqual(day.date,ISO8601DateFormatter().date(from:"2026-11-30T21:00:00Z"))
        for source in ["Сходить в магазин сегодня", "Сходить в магазин в полночь", "Сходить в магазин через 0 минут", "Сходить в магазин потом", "Сходить в магазин или завтра", "Купить 2 билета", "Каждый понедельник идти в магазин"] {
            XCTAssertFalse(LLMReminderIntent.confidentlyUndated(source))
        }
        let zeros = #"{"title":"Сходить в магазин","dayOffset":0,"hour":0,"relativeMinutes":0}"#
        for source in ["Сходить в магазин сегодня", "Сходить в магазин в полночь", "Сходить в магазин через ноль минут", "Каждый понедельник идти в магазин"] {
            do { _ = try await LocalLLMInterpreter { _,_,_ in zeros }.interpret(text:source,context:context()); XCTFail("Spoken temporal zero discarded") } catch { }
        }
        let weekly = #"{"title":"Поливать цветы","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[6]}"#
        for source in ["Каждую пятницу или четверг в 20:00 поливать цветы", "Каждую вторую пятницу в 20:00 поливать цветы", "Каждую пятницу кроме первой в 20:00 поливать цветы"] {
            do { _ = try await LocalLLMInterpreter { _,_,_ in weekly }.interpret(text:source,context:context()); XCTFail("Ambiguous repeat accepted") } catch { }
        }
        let positive = #"{"title":"Проверять прибор","repeatUnit":"minutes","interval":1}"#
        do { _ = try await LocalLLMInterpreter { _,_,_ in positive }.interpret(text:"Каждые 0 минут проверять прибор",context:context()); XCTFail("Zero period repaired to one minute") } catch { }
        let validDate = #"{"title":"Купить хлеб","month":3,"day":1,"hour":10}"#
        do { _ = try await LocalLLMInterpreter { _,_,_ in validDate }.interpret(text:"31 февраля в 10 утра купить хлеб",context:context()); XCTFail("Impossible spoken date repaired") } catch { }
    }

    func test605GrammarShapesLeaveUnfamiliarTimeUnconstrained() async throws {
        for (source, expected) in [("Сходить в магазин",LocalLLMInterpreter.GenerationShape.undated),("3 декабря купить молока",.dayOnly),("Через 45 минут проверить духовку",.relative),("Поставь будильник на 8 вечера",.timeOnly),("Напомни завтра в 10 утра купить хлеб",.clock),("Каждую пятницу в 20:00 поливать цветы",.weeklyClock),("3 декабря купить молока в полдень",.free)] {
            let evidence = try await LLMReminderIntent.sourceEvidence(source,context:context())
            XCTAssertEqual(LocalLLMInterpreter.shape(for:source,evidence:evidence),expected)
            let grammar = try LocalLLMInterpreter.grammar(for:source,evidence:evidence)
            if expected == .undated { XCTAssertFalse(grammar.components(separatedBy:"\n")[0].contains("relativeMinutes")); XCTAssertFalse(grammar.components(separatedBy:"\n")[0].contains("dayOffset")) }
            if expected == .dayOnly {
                let root = grammar.components(separatedBy:"\n")[0]
                XCTAssertFalse(root.contains("hour")); XCTAssertFalse(root.contains("dayOffset")); XCTAssertFalse(root.contains("weekday"))
                XCTAssertTrue(root.contains("ws month)")); XCTAssertFalse(root.contains("ws month)?"))
                XCTAssertTrue(root.contains("ws day)")); XCTAssertFalse(root.contains("ws day)?"))
            }
        }
    }

    func testCalendarRepeatsAndFirstFutureOccurrence() async throws {
        let fixtures: [(String, String, RecurrenceRule.Unit, Int)] = [
            ("Каждые 5 минут проверять прибор", #"{"title":"Проверять прибор","repeatUnit":"minutes","interval":5}"#, .minutes, 5),
            ("Каждые 2 часа пить воду", #"{"title":"Пить воду","repeatUnit":"hours","interval":2}"#, .hours, 2),
            ("Каждый день в 9 утра пить воду", #"{"title":"Пить воду","hour":9,"repeatUnit":"days","interval":1}"#, .days, 1),
            ("Каждые 3 дня в 9 утра пить воду", #"{"title":"Пить воду","hour":9,"repeatUnit":"days","interval":3}"#, .days, 3),
            ("Каждую неделю в 9 утра пить воду", #"{"title":"Пить воду","hour":9,"repeatUnit":"weeks","interval":1}"#, .weeks, 1),
            ("Каждый месяц оплатить счёт", #"{"title":"Оплатить счёт","repeatUnit":"months","interval":1}"#, .months, 1),
            ("Пятого числа каждого месяца оплатить счёт", #"{"title":"Оплатить счёт","repeatUnit":"months","interval":1,"monthDay":5}"#, .months, 1)
        ]
        for (text, json, unit, interval) in fixtures {
            let draft = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: text, context: context())
            XCTAssertEqual(draft.recurrence?.unit, unit); XCTAssertEqual(draft.recurrence?.interval, interval)
            let first = try XCTUnwrap(draft.date); let rule = try XCTUnwrap(draft.recurrence)
            if draft.datePrecision == .time { XCTAssertTrue(first > context().now); XCTAssertTrue(draft.alarmEnabled) }
            else { XCTAssertFalse(draft.alarmEnabled) }
            XCTAssertTrue(try rule.next(after: first, anchor: first) > first)
        }
        let selected = #"{"title":"Зарядка","hour":8,"repeatUnit":"weekdays","weekdays":[2,5]}"#
        let multiple = try await LocalLLMInterpreter { _, _, _ in selected }.interpret(text: "Каждый понедельник и четверг в 8 утра зарядка", context: context())
        XCTAssertEqual(multiple.date, ISO8601DateFormatter().date(from: "2026-12-03T05:00:00Z"))
        let tuesday = #"{"title":"Поливать цветы","hour":14,"repeatUnit":"weekdays","weekdays":[3]}"#
        let afterClock = try await LocalLLMInterpreter { _, _, _ in tuesday }.interpret(text: "Каждый вторник в 14:00 поливать цветы", context: context(now:"2026-12-01T12:00:00Z"))
        XCTAssertEqual(afterClock.date, ISO8601DateFormatter().date(from:"2026-12-08T11:00:00Z"))
    }

    func testNormalizationDoesNotInventTimeOrDisablePreferences() async throws {
        for (text,json) in [
            ("Купить хлеб", #"{"title":"Купить хлеб","temporal":"day","hour":10}"#),
            ("Завтра в 10 утра купить хлеб", #"{"title":"Купить хлеб","dayOffset":1,"hour":10,"alarm":false}"#),
            ("Завтра купить хлеб", #"{"title":"Купить хлеб","dayOffset":1,"calendar":false}"#),
            ("Завтра купить хлеб, но без будильника", #"{"title":"Купить хлеб","dayOffset":1,"alarm":true}"#)
        ] {
            do { _ = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text:text,context:context()); XCTFail("Unsafe normalization accepted") } catch { }
        }
        let off = #"{"title":"Купить хлеб","dayOffset":1,"hour":10,"alarm":false,"calendar":false}"#
        let explicit = try await LocalLLMInterpreter { _,_,_ in off }.interpret(text:"Завтра в 10 утра купить хлеб без будильника и без календаря", context:context())
        XCTAssertFalse(explicit.alarmEnabled); XCTAssertEqual(explicit.calendarEnabled,false)
        for text in ["Напомни мне завтра купить молока в 10 утра", "Завтра в 10 утра напомни мне купить молока", "Напомни купить молока завтра в 10 утра"] {
            let json = try reply(["title":text,"temporal":"time","dayOffset":1,"hour":10])
            let draft = try await LocalLLMInterpreter { _,_,_ in json }.interpret(text:text,context:context())
            XCTAssertEqual(draft.title,"Купить молока")
        }
    }

    func testNoInventedClockOrRepeatAndReanalysisAfterCorrection() async throws {
        for json in [
            #"{"title":"Купить молока","dayOffset":1,"hour":0,"repeatUnit":"months","interval":1,"monthDay":3}"#,
            #"{"title":"Купить молока","month":12,"day":3,"hour":0}"#
        ] {
            do { _ = try await LocalLLMInterpreter { _,_,_ in json }.interpret(text:"3 декабря купить молока",context:context()); XCTFail("Invented midnight/recurrence accepted") } catch { }
        }
        // A date-only parser result does not prove that an unfamiliar clock expression is absent.
        let noonJSON = #"{"title":"Купить молока","month":12,"day":3,"hour":12}"#
        let noon = try await LocalLLMInterpreter { _,_,_ in noonJSON }.interpret(text:"3 декабря купить молока в полдень",context:context())
        XCTAssertEqual(noon.date, ISO8601DateFormatter().date(from:"2026-12-03T09:00:00Z"))
        let capture = DiagnosticCapture()
        let interpreter = LocalLLMInterpreter(run:{_, user, _ in
            if user.contains("непонятно") { return LLMGeneration(text:#"{"title":"?","issues":["ambiguous"]}"#) }
            return LLMGeneration(text:#"{"title":"Купить хлеб","dayOffset":1,"hour":10}"#)
        },publish:{await capture.record($0)})
        do { _ = try await interpreter.interpret(text:"непонятно",context:context()); XCTFail("Ambiguity accepted") } catch { }
        let failed = await capture.last
        let corrected = try await interpreter.interpret(text:"Напомни завтра в 10 утра купить хлеб",context:context())
        let success = await capture.last
        XCTAssertTrue(failed?.id != success?.id); XCTAssertEqual(success?.status,.success)
        XCTAssertEqual(corrected.title,"Купить хлеб"); XCTAssertTrue(corrected.alarmEnabled)
        XCTAssertFalse(try LocalLLMInterpreter.grammar(for:"Сходить в магазин").contains("\\\"alarm\\\":"))
        XCTAssertTrue(try LocalLLMInterpreter.grammar(for:"Завтра без будильника").contains("\\\"alarm\\\":"))
    }

    func testInputBudgetAndDiagnosticAttemptLifecycle() async throws {
        XCTAssertNoThrow(try LLMTokenBudget.validateInputCount(1536))
        XCTAssertThrowsError(try LLMTokenBudget.validateInputCount(1537))
        XCTAssertThrowsError(try LLMTokenBudget.validateInputCount(0))
        var viewed = LLMDiagnostic(); viewed.captureJSON("selected JSON"); viewed.finish(.success)
        let snapshot = viewed
        viewed.captureJSON("later JSON")
        XCTAssertEqual(snapshot.json,"selected JSON"); XCTAssertTrue(snapshot.isJSONCurrent)
        let capture = DiagnosticCapture()
        let json = #"{"title":"Покупки"}"#
        let interpreter = LocalLLMInterpreter(run:{_,_,_ in LLMGeneration(text:json)},publish:{await capture.record($0)})
        _ = try await interpreter.interpret(text:"Покупки",context:context())
        let first = await capture.last
        XCTAssertEqual(first?.status,.success); XCTAssertTrue(first?.isJSONCurrent == true); XCTAssertTrue(first?.finishedOn != nil)
        let failed = LocalLLMInterpreter(run:{_,_,_ in throw LLMReminderIntent.IntentError.tooLong},publish:{await capture.record($0)})
        do { _ = try await failed.interpret(text:String(repeating:"Длинная фраза ",count:2000),context:context()); XCTFail("Long input accepted") } catch { }
        let second = await capture.last
        XCTAssertTrue(first?.id != second?.id); XCTAssertEqual(second?.status,.failed)
        let history = await capture.reports
        let startedSecond = history.first { $0.id == second?.id }
        XCTAssertEqual(startedSecond?.status,.running); XCTAssertNil(startedSecond?.json)
        XCTAssertEqual(second?.errorCode,"input_too_long"); XCTAssertNil(second?.json); XCTAssertFalse(second?.isJSONCurrent ?? true)
        let cancellationContext = context()
        let cancelled = Task { () async throws -> ReminderDraft in
            withUnsafeCurrentTask { $0?.cancel() }
            return try await interpreter.interpret(text:"отмена",context:cancellationContext)
        }
        do { _ = try await cancelled.value; XCTFail("Cancellation ignored") } catch { }
        let last = await capture.last
        XCTAssertEqual(last?.status,.cancelled); XCTAssertNil(last?.json)
    }

    func testDeviceJSONNormalizationAndNumbering() async throws {
        let dayClock = #"{"title":"Купить хлеб","temporal":"day","dayOffset":1,"hour":10}"#
        let draft = try await LocalLLMInterpreter { _, _, _ in dayClock }.interpret(text: "Напомни завтра в 10 утра купить хлеб", context: context())
        XCTAssertEqual(draft.datePrecision, .time)
        XCTAssertEqual(draft.date, ISO8601DateFormatter().date(from: "2026-12-02T07:00:00Z"))
        let missingRule = #"{"title":"Поливать цветы","temporal":"time","weekday":3,"hour":14,"weekdays":[3]}"#
        let weekly = try await LocalLLMInterpreter { _, _, _ in missingRule }.interpret(text: "Каждый вторник в 14:00 поливать цветы", context: context())
        XCTAssertEqual(weekly.recurrence?.unit, .weekdays); XCTAssertEqual(weekly.recurrence?.interval, 1)
        let missingInterval = #"{"title":"Поливать цветы","hour":14,"repeatUnit":"weekdays","weekdays":[3]}"#
        let noInterval = try await LocalLLMInterpreter { _, _, _ in missingInterval }.interpret(text: "Каждый вторник в 14:00 поливать цветы", context: context())
        XCTAssertEqual(noInterval.recurrence?.interval, 1)
        let incorrectMonday = #"{"title":"Напомни мне надеть штаны каждый понедельник в 8 утра","temporal":"time","dayOffset":0,"hour":8,"weekdays":[1],"alarm":false}"#
        do { _ = try await LocalLLMInterpreter { _, _, _ in incorrectMonday }.interpret(text: "Напомни мне надеть штаны каждый понедельник в 8 утра", context: context()); XCTFail("Wrong Sunday/alarm accepted") } catch { }
        let correctMonday = #"{"title":"Напомни мне надеть штаны каждый понедельник в 8 утра","hour":8,"repeatUnit":"weekdays","weekdays":[2]}"#
        let monday = try await LocalLLMInterpreter { _, _, _ in correctMonday }.interpret(text: "Напомни мне надеть штаны каждый понедельник в 8 утра", context: context())
        XCTAssertEqual(monday.title, "Надеть штаны"); XCTAssertTrue(monday.alarmEnabled)
        XCTAssertEqual(monday.date, ISO8601DateFormatter().date(from: "2026-12-07T05:00:00Z"))
    }

    func testTemporalOmissionsAreNotSuccessfulPlainTasks() async throws {
        let phrases = ["Поставь будильник на 8 вечера", "Напомни мне завтра купить молока в 10 утра", "Напомни мне завтра в 10 утра купить хлеб", "Через 45 минут проверить духовку", "3 декабря купить молока", "Каждый вторник в 18:00 поливать цветы", "Завтра купить хлеб, но без будильника"]
        let json = try reply()
        for phrase in phrases {
            do {
                _ = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: phrase, context: context())
                XCTFail("Temporal omission accepted")
            } catch { }
        }
        let plain = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: "Сходить в магазин", context: context())
        XCTAssertNil(plain.date)
        // A recurrence the rule parser does not understand must not veto a valid LLM result.
        let weekly = try reply(["temporal": "time", "weekday": 3, "hour": 18, "repeatUnit": "weekdays", "interval": 1, "weekdays": [3]])
        let draft = try await LocalLLMInterpreter { _, _, _ in weekly }.interpret(text: "Каждый вторник в 18:00 поливать цветы", context: context())
        XCTAssertEqual(draft.recurrence?.weekdays, [3])
    }

    func testSparseExamplesAreCompleteAndValid() async throws {
        let examples = LocalLLMInterpreter.system.split(separator: "\n").compactMap { line -> (String, String)? in
            let parts = line.components(separatedBy: " -> ")
            return parts.count == 2 ? (parts[0], parts[1]) : nil
        }
        XCTAssertEqual(examples.count, 12)
        for (phrase, json) in examples {
            let draft = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: phrase, context: context())
            XCTAssertFalse(draft.title.isEmpty)
            XCTAssertNoThrow(try draft.validated(now: context().now))
        }
        for json in [#"{"title":"Task","temporal":"none","bogus":true}"#, #"{"title":"Task","temporal":"time","hour":"ten"}"#] {
            do { _ = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: "x", context: context()); XCTFail("Invalid schema accepted") } catch { }
        }
    }

    func testDiagnosticsDistinguishFailureStagesAndKeepJSONPrivate() async throws {
        let cases: [(String, String, LLMDiagnostic.Stage)] = [
            ("not JSON", "json_invalid", .jsonDecoding),
            (#"{"title":"Task","temporal":"time","hour":"ten"}"#, "json_schema_field", .jsonDecoding),
            (#"{"title":"","temporal":"none"}"#, "title_missing", .semanticValidation),
            (#"{"title":"Task","temporal":"none","hour":10}"#, "parameters_conflict", .semanticValidation),
            (#"{"title":"Task","temporal":"time"}"#, "time_missing", .semanticValidation),
            (#"{"title":"Task","temporal":"none","repeatUnit":"yearly"}"#, "recurrence_unsupported", .jsonDecoding),
            (#"{"title":"Task","temporal":"none","issues":["ambiguous"]}"#, "model_reported_issues", .semanticValidation)
        ]
        for (json, code, stage) in cases {
            let reports = DiagnosticCapture()
            let interpreter = LocalLLMInterpreter(run: { _, _, _ in LLMGeneration(text: json) }, publish: { await reports.record($0) })
            do { _ = try await interpreter.interpret(text: "x", context: context()); XCTFail("Invalid response accepted") } catch { }
            let captured = await reports.last
            let last = try XCTUnwrap(captured)
            XCTAssertEqual(last.errorCode, code); XCTAssertEqual(last.stage, stage); XCTAssertEqual(last.json, json)
            XCTAssertFalse(last.report(includeJSON: false).contains(json))
            XCTAssertTrue(last.report(includeJSON: true).contains(json))
        }
        let reports = DiagnosticCapture()
        let interpreter = LocalLLMInterpreter(run: { _, _, _ in
            var metrics = LLMMetrics(); metrics.stage = .generation; metrics.loadMS = 10; metrics.inputTokens = 123
            throw LLMGenerationFailure(code: "runtime_timeout", message: "Timeout", metrics: metrics, partialJSON: "{partial")
        }, publish: { await reports.record($0) })
        do { _ = try await interpreter.interpret(text: "x", context: context()); XCTFail("Runtime failure accepted") } catch { }
        let captured = await reports.last
        let last = try XCTUnwrap(captured)
        XCTAssertEqual(last.errorCode, "runtime_timeout"); XCTAssertEqual(last.stage, .generation)
        XCTAssertEqual(last.metrics.inputTokens, 123); XCTAssertEqual(last.json, "{partial")
    }

    func testValidResponsesForDevicePhrasesAndExplicitOptOut() async throws {
        let fixtures: [(String, [String: Any])] = [
            ("Поставь будильник на 8 вечера", ["title": "Будильник", "temporal": "time", "hour": 20, "alarm": true]),
            ("Напомни мне завтра купить молока в 10 утра", ["temporal": "time", "dayOffset": 1, "hour": 10]),
            ("Напомни мне завтра в 10 утра купить хлеб", ["title": "Купить хлеб", "temporal": "time", "dayOffset": 1, "hour": 10]),
            ("Сходить в магазин", ["title": "Сходить в магазин"]),
            ("Через 45 минут проверить духовку", ["temporal": "relative", "relativeMinutes": 45]),
            ("Каждый вторник в 18:00 поливать цветы", ["temporal": "time", "weekday": 3, "hour": 18, "repeatUnit": "weekdays", "interval": 1, "weekdays": [3]]),
            ("3 декабря купить молока", ["temporal": "day", "month": 12, "day": 3]),
            ("Завтра купить хлеб, но без будильника", ["temporal": "day", "dayOffset": 1, "alarm": false])
        ]
        for (source, values) in fixtures {
            let json = try reply(values)
            let draft = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: source, context: context())
            XCTAssertEqual(draft.sourceText, source)
            if source == "Сходить в магазин" { XCTAssertNil(draft.date); XCTAssertFalse(draft.alarmEnabled) }
            else { XCTAssertTrue(draft.date != nil) }
            if source.contains("без будильника") { XCTAssertFalse(draft.alarmEnabled) }
        }
        let silentOptOutLoss = try reply(["temporal": "day", "dayOffset": 1])
        let suppliedOptOut = try await LocalLLMInterpreter { _, _, _ in silentOptOutLoss }.interpret(text: "Завтра купить хлеб, но без будильника", context: context())
        XCTAssertEqual(suppliedOptOut.alarmPreference, false)
        let wrong = try reply(["temporal": "day", "dayOffset": 1, "alarm": true])
        do { _ = try await LocalLLMInterpreter { _, _, _ in wrong }.interpret(text: "Завтра купить хлеб, но без будильника", context: context()); XCTFail("Opt-out ignored") } catch { }
    }

    func testNoneDayTimeAndExplicitPreferences() async throws {
        let plain = try await interpret()
        XCTAssertNil(plain.date); XCTAssertFalse(plain.alarmEnabled); XCTAssertEqual(plain.calendarEnabled, false)
        let day = try await interpret(["temporal": "day", "month": 12, "day": 3])
        XCTAssertEqual(day.date, ISO8601DateFormatter().date(from: "2026-12-02T21:00:00Z"))
        XCTAssertEqual(day.datePrecision, .day); XCTAssertFalse(day.alarmEnabled); XCTAssertEqual(day.calendarEnabled, true)
        XCTAssertNoThrow(try day.validated(now: context().now))
        let timed = try await interpret(["temporal": "time", "dayOffset": 1, "hour": 10])
        XCTAssertEqual(timed.date, ISO8601DateFormatter().date(from: "2026-12-02T07:00:00Z"))
        XCTAssertTrue(timed.alarmEnabled); XCTAssertEqual(timed.calendarEnabled, true)
        let explicit = try await interpret(["temporal": "time", "dayOffset": 1, "hour": 10, "alarm": false, "calendar": false])
        XCTAssertFalse(explicit.alarmEnabled); XCTAssertEqual(explicit.calendarEnabled, false)
        let unavailable = try await interpret(["temporal": "time", "hour": 18], context: context(calendarEnabled: false))
        XCTAssertEqual(unavailable.calendarEnabled, false)
        let raw = try JSONDecoder().decode(LLMReminderIntent.self, from: Data(reply().utf8))
        XCTAssertNil(raw.alarm); XCTAssertNil(raw.calendar)
    }
    func testTimeOnlyRolloverRelativeAndWeekdays() async throws {
        let next = try await interpret(["temporal": "time", "hour": 18], context: context(now: "2026-12-01T17:00:00Z"))
        XCTAssertEqual(next.date, ISO8601DateFormatter().date(from: "2026-12-02T15:00:00Z"))
        let relative = try await interpret(["temporal": "relative", "relativeMinutes": 45])
        XCTAssertEqual(relative.date, context().now.addingTimeInterval(2700)); XCTAssertTrue(relative.alarmEnabled)
        let weekly = try await interpret(["temporal": "time", "weekday": 3, "hour": 18, "repeatUnit": "weekdays", "interval": 1, "weekdays": [3]])
        XCTAssertEqual(weekly.recurrence?.weekdays, [3]); XCTAssertEqual(weekly.date, ISO8601DateFormatter().date(from: "2026-12-01T15:00:00Z"))
        let monthly = try await interpret(["repeatUnit": "months", "interval": 1, "monthDay": 5])
        XCTAssertEqual(monthly.datePrecision, .day); XCTAssertFalse(monthly.alarmEnabled)
        XCTAssertEqual(monthly.date, ISO8601DateFormatter().date(from: "2026-12-04T21:00:00Z"))
        let minutes = try await interpret(["repeatUnit": "minutes", "interval": 5])
        XCTAssertEqual(minutes.date, context().now.addingTimeInterval(300)); XCTAssertEqual(minutes.recurrence?.unit, .minutes)
    }
    func testInvalidPastContradictoryAndIncompleteResponses() async throws {
        let invalid: [[String: Any]] = [
            ["temporal": "day", "year": 2026, "month": 2, "day": 30],
            ["temporal": "day", "month": 11, "day": 30],
            ["temporal": "time", "dayOffset": 0, "hour": 9],
            ["repeatUnit": "minutes", "interval": 0],
            ["repeatUnit": "unknown", "interval": 1],
            ["temporal": "relative", "relativeMinutes": -5],
            ["issues": ["ambiguous"]], ["temporal": "none", "hour": 9], ["calendar": true]
        ]
        for value in invalid {
            do { _ = try await interpret(value); XCTFail("Unsafe response accepted") } catch { }
        }
        for json in ["not JSON", "{}"] {
            do { _ = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: "x", context: context()); XCTFail("Missing fields accepted") } catch { }
        }
        var missing = try JSONSerialization.jsonObject(with: Data(reply().utf8)) as! [String: Any]
        missing.removeValue(forKey: "calendar")
        XCTAssertNil(try JSONDecoder().decode(LLMReminderIntent.self, from: JSONSerialization.data(withJSONObject: missing)).calendar)
        let needsTime = try await interpret(["temporal": "day", "dayOffset": 1, "alarm": true])
        XCTAssertTrue(needsTime.alarmEnabled); XCTAssertTrue(needsTime.warnings.contains(.missingTime))
        XCTAssertFalse(needsTime.canCreate(now: context().now, alarmEnabled: true))
    }
    func testTimezoneAndDSTInvalidWallClock() async throws {
        do {
            _ = try await interpret(["temporal": "time", "year": 2027, "month": 3, "day": 14, "hour": 2, "minute": 30], context: context(now: "2027-03-13T15:00:00Z", zone: "America/New_York"))
            XCTFail("Nonexistent wall clock accepted")
        } catch { }
        do {
            _ = try await interpret(["temporal": "time", "hour": 2, "minute": 30], context: context(now: "2027-03-13T15:00:00Z", zone: "America/New_York"))
            XCTFail("Rollover shifted a nonexistent clock time")
        } catch { }
        let tokyo = try await interpret(["temporal": "time", "dayOffset": 1, "hour": 10], context: context(zone: "Asia/Tokyo"))
        XCTAssertEqual(tokyo.date, ISO8601DateFormatter().date(from: "2026-12-02T01:00:00Z"))
    }
    func testLateCancelledReplyCannotReplaceASecondInterpretation() async throws {
        let json = try reply()
        let gate = DelayedReply()
        let interpreter = LocalLLMInterpreter { _, user, _ in
            if user.contains("slow") { return await gate.wait() }
            return json
        }
        let context = context()
        let first = Task { try await interpreter.interpret(text: "slow", context: context) }
        while !(await gate.isWaiting) { await Task.yield() }
        let second = try await interpreter.interpret(text: "new request", context: context)
        first.cancel()
        await gate.release(json)
        do { _ = try await first.value; XCTFail("Stale reply accepted") } catch is CancellationError { } catch { XCTFail("Unexpected error") }
        XCTAssertEqual(second.sourceText, "new request")
    }

    func testCancellationNeverReturnsACompletedDraft() async throws {
        let json = try reply()
        let interpreter = LocalLLMInterpreter { _, _, _ in json }
        let context = context()
        let operation = Task { () async throws -> ReminderDraft in
            withUnsafeCurrentTask { $0?.cancel() }
            return try await interpreter.interpret(text: "request", context: context)
        }
        do { _ = try await operation.value; XCTFail("Cancelled result accepted") } catch is CancellationError { } catch { XCTFail("Unexpected error") }
    }
}

@MainActor
final class LLMEditingTests: XCTestCase {
    func testDiagnosticReportsRejectLateRequestsAndCanBeCleared() {
        let diagnostics = LLMDiagnostics()
        let old = LLMDiagnostic()
        var recent = LLMDiagnostic(); recent.stage = .success
        diagnostics.record(recent); diagnostics.record(old)
        XCTAssertEqual(diagnostics.last?.id, recent.id)
        diagnostics.clear(); diagnostics.record(recent)
        XCTAssertNil(diagnostics.last)
        diagnostics.record(LLMDiagnostic())
        let currentID = diagnostics.last!.id
        diagnostics.memoryWarning(attemptID: currentID, sample: LLMMemorySample(phase: "warning_generation"))
        XCTAssertEqual(diagnostics.last?.status, .running)
        XCTAssertEqual(diagnostics.last?.metrics.memoryWarningCount, 1)
        diagnostics.record(old)
        XCTAssertEqual(diagnostics.last?.id, currentID)
    }

    func testDateEditsRecomputeOnlyUntouchedCalendarDefault() {
        var fields = VoiceTaskFields()
        let date = Date(timeIntervalSince1970: 1_900_000_000)
        fields.apply(ReminderDraft(sourceText: "plain", title: "Task", date: nil, warnings: [], calendarEnabled: false), calendarAvailable: true)
        fields.editDate(date, calendarAvailable: true)
        XCTAssertTrue(fields.calendarEnabled)
        fields.editCalendar(false)
        fields.editDate(date.addingTimeInterval(86400), calendarAvailable: true)
        XCTAssertFalse(fields.calendarEnabled)
        var explicit = VoiceTaskFields()
        explicit.apply(ReminderDraft(sourceText: "no calendar", title: "Task", date: nil, warnings: [], calendarEnabled: false, calendarPreference: false), calendarAvailable: true)
        explicit.editDate(date, calendarAvailable: true)
        XCTAssertFalse(explicit.calendarEnabled)
    }

    func testManualParametersAndVisibleTitleWinAgainstLateAnalysis() {
        var fields = VoiceTaskFields()
        let date = Date(timeIntervalSince1970: 1_900_000_000)
        fields.apply(ReminderDraft(sourceText: "first", title: "Parsed", date: date, warnings: []))
        fields.editTitle("User title"); fields.editDate(date.addingTimeInterval(600)); fields.editPrecision(.day)
        fields.editAlarm(false); fields.editCalendar(false); fields.editRecurrence(RecurrenceRule(unit: .days, interval: 3))
        fields.apply(ReminderDraft(sourceText: "new", title: "Late model title", date: date.addingTimeInterval(1200), warnings: [], alarmEnabled: true, calendarEnabled: true))
        let snapshot = fields.draft(text: "new", title: fields.title)
        XCTAssertEqual(snapshot.title, "User title"); XCTAssertEqual(snapshot.date, date.addingTimeInterval(600))
        XCTAssertEqual(snapshot.datePrecision, .day); XCTAssertFalse(snapshot.alarmEnabled); XCTAssertEqual(snapshot.calendarEnabled, false)
        XCTAssertEqual(snapshot.recurrence?.interval, 3)
    }
}

private actor DelayedReply {
    private var continuation: CheckedContinuation<String, Never>?
    var isWaiting: Bool { continuation != nil }
    func wait() async -> String { await withCheckedContinuation { continuation = $0 } }
    func release(_ value: String) { continuation?.resume(returning: value); continuation = nil }
}

private actor DiagnosticCapture {
    private(set) var last: LLMDiagnostic?
    private(set) var reports: [LLMDiagnostic] = []
    func record(_ report: LLMDiagnostic) { last = report; reports.append(report) }
}
