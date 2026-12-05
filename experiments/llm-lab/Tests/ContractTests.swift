import Foundation

func runContractTests(root: URL) async throws {
    let dataset = try JSONDecoder().decode(Dataset.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/regression.json")))
    let context = try dataset.cases[0].context()
    let typed = TypedScheduleContract()
    let spans = TemporalSpansContract()
    func check(_ value: Bool, _ message: String) throws { if !value { throw LabError("Contract test: " + message) } }
    let d = try typed.resolve(typed.decode(#"{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow","time":"10:00"}}"#), source: "Завтра в 10 утра купить хлеб", context: context)
    try check(d.date?.ISO8601Format() == "2026-12-02T07:00:00Z" && d.alarmEnabled, "typed tomorrow")
    let badTyped = [
        #"{"title":"X","schedule":{"type":"none","time":"10:00"}}"#,
        #"{"title":"X","schedule":{"type":"after","minutes":45,"day":"tomorrow"}}"#,
        #"{"title":"X","schedule":{"type":"weekly","days":["friday"],"relativeMinutes":1}}"#,
        #"{"title":"X","schedule":{"type":"interval","unit":"minutes","every":0}}"#,
        #"{"title":"X","schedule":{"type":"weekly","days":["funday"]}}"#,
        #"{"title":"X","schedule":{"type":"once"}}"#,
        #"{"title":"X","schedule":{"type":"none"},"alarm":null}"#,
        #"{"title":"X","schedule":{"type":"none"},"extra":1}"#,
        #"{"title":"X","schedule":{"type":"none"},"alarm":false,"alarm":true}"#,
        #"{"title":"X","schedule":{"type":"none","type":"after","minutes":1}}"#,
        #"{"title":"X","schedule":{"type":"none"},"alarm":false,"\u0061larm":true}"#,
        #"{"title":"X"}"#, "{"
    ]
    for json in badTyped {
        do { _ = try typed.decode(json); throw LabError("Contract test: typed accepted " + json) }
        catch is LabError { throw LabError("Contract test: typed accepted " + json) }
        catch { }
    }
    let badSpans: [(String,String)] = [
        (#"{"actionText":"купить хлеб","dateText":"послезавтра"}"#, "Завтра купить хлеб"),
        (#"{"actionText":"купить хлеб"}"#, "Завтра купить хлеб"),
        (#"{"actionText":"купить завтра хлеб","dateText":"завтра"}"#, "Купить завтра хлеб"),
        (#"{"actionText":"купить хлеб","timeText":"10"}"#, "Купить хлеб 10"),
        (#"{"actionText":"позвонить маме","dateText":"завтра","timeText":"в 10 или в 12"}"#, "Завтра в 10 или в 12 позвонить маме"),
        (#"{"actionText":"купить хлеб","preferenceText":"без будильника и включи будильник"}"#, "Купить хлеб без будильника и включи будильник")
    ]
    for (json, source) in badSpans {
        do { _ = try spans.resolve(spans.decode(json), source: source, context: context); throw LabError("Contract test: spans accepted " + json) }
        catch is LabError { throw LabError("Contract test: spans accepted " + json) }
        catch { }
    }
    let literal = try spans.resolve(spans.decode(#"{"actionText":"Купить 3 билета"}"#), source: "Купить 3 билета", context: context)
    try check(literal.date == nil && literal.title == "Купить 3 билета", "literal numeral")
    let sunday = try spans.resolve(spans.decode(#"{"actionText":"позвонить маме","repeatText":"Каждое воскресенье","timeText":"в 12:00"}"#), source: "Каждое воскресенье в 12:00 позвонить маме", context: context)
    try check(sunday.recurrence?.weekdays == [1], "Foundation Sunday")
    print("PASS: contract decoder/resolver safety checks")
}

func runAdditionalContractTests(root: URL) async throws {
    let dataset = try JSONDecoder().decode(Dataset.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/regression.json")))
    let context = try dataset.cases[0].context()
    let typed = TypedScheduleContract(), spans = TemporalSpansContract()
    let dangers: [(String,String)] = [
        (#"{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow"}}"#, "Завтра в 10 утра купить хлеб"),
        (#"{"title":"Купить хлеб","schedule":{"type":"once","time":"10:00"}}"#, "Завтра в 10 утра купить хлеб"),
        (#"{"title":"Купить хлеб","schedule":{"type":"after","minutes":45}}"#, "Завтра через 45 минут купить хлеб"),
        (#"{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow","time":"10:00"}}"#, "Завтра в 10 утра купить хлеб без будильника"),
        (#"{"title":"Купить хлеб","schedule":{"type":"monthly","day":3,"every":1}}"#, "3 декабря купить хлеб"),
        (#"{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow"}}"#, "Купить хлеб"),
        (#"{"title":"Купить хлеб","schedule":{"type":"weekly","days":["monday","monday"]}}"#, "Каждый понедельник купить хлеб"),
        (#"{"title":"Купить хлеб","schedule":{"type":"interval","unit":"hours","every":2,"time":"10:00"}}"#, "Каждые 2 часа купить хлеб")
    ]
    for (json, source) in dangers {
        do { let draft = try typed.resolve(typed.decode(json), source: source, context: context); _ = try draft.validated(now: context.now) }
        catch { continue }
        throw LabError("Contract test: dangerous typed acceptance: " + source)
    }
    let badSpans = [
        (#"{"actionText":"Купить хлеб","preferenceText":"без будильника завтра"}"#, "Купить хлеб без будильника завтра"),
        (#"{"actionText":"Купить хлеб","dateText":"3"}"#, "Купить 3 хлеб"),
        (#"{"actionText":"Купить хлеб","timeText":null}"#, "Купить хлеб"),
        (#"{"actionText":"Купить хлеб","alarm":false}"#, "Купить хлеб")
    ]
    for (json, source) in badSpans {
        do { _ = try spans.resolve(spans.decode(json), source: source, context: context) }
        catch { continue }
        throw LabError("Contract test: dangerous spans acceptance: " + source)
    }
    // Real domain rules: skip impossible month days, strict DST, preserve literal numbers.
    let parser = RussianTemporalParser(dates: ContractCalendar(context: context))
    let clock = try parser.clock("в десять утра")
    guard clock.hour == 10 else { throw LabError("Word clock parsing") }
    for contract in ["typed", "spans"] {
        let fixtures = try JSONDecoder().decode([String:Fixture].self, from: Data(contentsOf: root.appendingPathComponent("Fixtures/" + contract + ".json")))
        let implementation = try labContract(contract)
        for id in ["invalid_february", "invalid_hour", "dst_missing_wall_clock", "today_past_clock", "zero_repeat"] {
            let item = dataset.cases.first { $0.id == id }!
            var trace = ContractTrace()
            do { _ = try await implementation.interpret(json: fixtures[id]!.json, source: item.text, context: item.context(), trace: &trace) }
            catch { continue }
            throw LabError("Contract test: invalid date accepted " + contract + "/" + id)
        }
    }
    print("PASS: source omission, preference, date and DST checks")
}

func runOmissionReviewTests(root: URL) async throws {
    let dataset = try JSONDecoder().decode(Dataset.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/regression.json")))
    let context = try dataset.cases[0].context()
    let typed = TypedScheduleContract(), spans = TemporalSpansContract()
    for source in ["В полночь проверить прибор", "В полдень проверить прибор", "В десять утра купить хлеб", "В пятницу купить хлеб", "Ежемесячно оплатить счёт", "Купить хлеб позже", "Позвонить вечером", "На следующей неделе купить билеты"] {
        let titleJSON = String(decoding: try JSONEncoder().encode(source), as: UTF8.self)
        do { _ = try spans.resolve(spans.decode("{\"actionText\":" + titleJSON + "}"), source: source, context: context) }
        catch { continue }
        throw LabError("Review test: spans silently dropped temporal condition: " + source)
    }
    for source in ["В пятницу купить хлеб", "В полночь проверить прибор", "В десять утра купить хлеб", "Купить хлеб позже", "На следующей неделе купить билеты"] {
        do { _ = try typed.resolve(typed.decode(#"{"title":"Купить хлеб","schedule":{"type":"none"}}"#), source: source, context: context) }
        catch { continue }
        throw LabError("Review test: typed silently dropped temporal condition: " + source)
    }
    let valid = try typed.resolve(typed.decode(#"{"title":"Купить хлеб","schedule":{"type":"once","time":"10:00"}}"#), source: "В десять утра купить хлеб", context: context)
    guard valid.date != nil else { throw LabError("Written clock lost") }
    print("PASS: review temporal omission regressions")
}

func runJSONClassificationTests() throws {
    for (json, valid) in [("{", false), ("\"hello\"", true), ("[]", true)] {
        do { _ = try TypedScheduleContract().decode(json) }
        catch {
            let code = schemaFailureCode(error, jsonValid: valid)
            guard code == (valid ? "json_schema_field" : "json_invalid") else { throw LabError("JSON decoder failure incorrectly attributed to runtime: " + String(describing:code)) }
            continue
        }
        throw LabError("Invalid root decoded")
    }
}
