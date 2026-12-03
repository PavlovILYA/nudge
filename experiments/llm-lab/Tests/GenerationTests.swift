import Foundation

func runGenerationTests(root: URL) async throws {
    let data = try JSONDecoder().decode(Dataset.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/regression.json")))
    let context = try data.cases[0].context()
    func check(_ value: Bool, _ why: String) throws { if !value { throw LabError("Generation check: " + why) } }
    let weekly = SourceGrammarHints("Каждое воскресенье в 12:00 позвонить маме")
    try check(weekly.typedAlternatives == ["weekly", "reject"], "weekly must not default to none")
    try check(weekly.timeCandidates == ["в 12:00"] && weekly.repeatCandidates == ["Каждое воскресенье"], "copy source, not computed values")
    let typed = TypedScheduleContract(), spans = TemporalSpansContract()
    let grammar = try await typed.grammar(source: "Каждое воскресенье в 12:00 позвонить маме", context: context)
    let schedule = grammar.components(separatedBy: "\n").first { $0.hasPrefix("schedule ::=") } ?? ""
    let rootRule = grammar.components(separatedBy: "\n")[0]
    try check(!schedule.contains("none") && schedule.contains("weekly") && schedule.contains("reject"), "source-aware discriminant")
    try check(!rootRule.contains("alarm") && !rootRule.contains("calendar"), "unspoken controls excluded")
    let undated = try await spans.grammar(source: "Сходить в магазин", context: context)
    try check(!undated.components(separatedBy: "\n")[0].contains("timeText"), "undated must not invent clock")
    try check(!undated.components(separatedBy: "\n")[0].contains("preferenceText"), "unspoken preferences excluded")
    let numberedAction = SourceGrammarHints("Завтра в 10:00 обсудить план на 2027 год")
    try check(numberedAction.timeCandidates == ["в 10:00"] && numberedAction.timeClauseCount == 1, "year inside action is not a clock")
    let unknown = try await spans.grammar(source:"Вчера купить хлеб",context:context)
    try check(!unknown.components(separatedBy:"\n")[0].contains(")?"), "unknown temporal cue must not disappear as an optional field")
    var rejectedUnknown = false
    do { _ = try spans.resolve(spans.decode(#"{"actionText":"Вчера купить хлеб"}"#),source:"Вчера купить хлеб",context:context) }
    catch { rejectedUnknown = true }
    try check(rejectedUnknown, "unknown temporal phrase cannot become an undated action")
    let combined = SourceGrammarHints("Каждый понедельник и пятницу в 09:00 заниматься спортом")
    try check(combined.repeatCandidates == ["Каждый понедельник и пятницу"], "preserve entire repeat clause")
    let after = SourceGrammarHints("Через сорок пять минут проверить чайник")
    try check(after.typedAlternatives == ["after", "reject"] && after.dateCandidates == ["Через сорок пять минут"], "relative source phrase")
    let conflict = SourceGrammarHints("Завтра в 10 или в 12 позвонить маме")
    try check(conflict.timeCandidates == ["в 10 или в 12"], "keep alternatives for safe parser rejection")
    let escaped = grammarLiteral("«ёлка» \\\" 😀")
    try check(escaped.hasPrefix("\"") && !escaped.contains("\n"), "GBNF literal escaping")
    // Reproducible v2 resolver defects: do not accept positive model amounts for a
    // source zero, or silently collapse two independent temporal constraints.
    for (source,json) in [
        ("Через ноль минут выключить плиту", #"{"title":"Выключить плиту","schedule":{"type":"after","minutes":1}}"#),
        ("Завтра послезавтра купить хлеб", #"{"title":"Купить хлеб","schedule":{"type":"once","day":"tomorrow"}}"#),
        ("В 10:00 в 12:00 позвонить маме", #"{"title":"Позвонить маме","schedule":{"type":"once","time":"10:00"}}"#)
    ] {
        do { _ = try typed.resolve(typed.decode(json), source:source, context:context) }
        catch { continue }
        throw LabError("Generation check: conflicting source accepted: " + source)
    }
    // All ranges include UTF16-surrogate and combining characters before spans.
    let unicode = try spans.resolve(spans.decode(#"{"actionText":"Купить 😀 ёлку","dateText":"Завтра","timeText":"в 12:00"}"#),source:"Купить 😀 ёлку  Завтра\tв 12: 0 0",context:context)
    try check(unicode.title == "Купить 😀 ёлку", "UTF16 and ё/е action preservation")
    let disjoint = try spans.resolve(spans.decode(#"{"actionText":"Купить ёлку","dateText":"завтра","timeText":"в 10 утра"}"#),source:"Купить завтра ёлку в 10 утра",context:context)
    try check(disjoint.title == "Купить ёлку", "interrupted action")
    for (source,json) in [
        ("Завтра завтра купить ёлку", #"{"actionText":"Купить ёлку","dateText":"завтра"}"#),
        ("Завтра в 10 утра купить ёлку", #"{"actionText":"Купить ёлку","dateText":"Завтра в 10 утра","timeText":"в 10 утра"}"#)
    ] {
        do { _ = try spans.resolve(spans.decode(json),source:source,context:context) }
        catch { continue }
        throw LabError("Generation check: repeated/overlapping spans accepted")
    }
    let boundary = SourceGrammarHints("Каждый четверг и субботу в 19:15 разбирать архив")
    try check(boundary.timeCandidates == ["в 19:15"], "clock boundary must not consume action verbs starting with раз")
    let compound = try SourceAction.extract(source: "Завтра в 16:25 отправить чертёж без будильника и без календаря", locale: context.locale)
    try check(compound == "Отправить чертёж", "compound preferences excluded from source action")
    let nativeTyped = try typed.resolve(typed.decode(#"{"schedule":{"type":"once","day":"tomorrow","time":"10:00"}}"#), source:"Купить завтра молока в 10 утра", context:context)
    try check(nativeTyped.title == "Купить молока", "typed source action without model title")
    let nativeSpans = try spans.resolve(spans.decode(#"{"dateText":"завтра","timeText":"в 10 утра"}"#),source:"Купить завтра молока в 10 утра",context:context)
    try check(nativeSpans.title == "Купить молока", "spans source action without model actionText")
    var optimizedTrace = ContractTrace()
    let optimized = try await OptimizedFlatContract().interpret(json:#"{"title":"Заказать чертёж","dayOffset":1,"hour":16,"minute":25,"alarm":false,"calendar":false}"#,source:"Завтра в 16:25 отправить чертёж без будильника и без календаря",context:context,trace:&optimizedTrace)
    try check(optimized.title == "Отправить чертёж", "experimental Flat corrects compound-preference evidence without changing production")
    for (source,json) in [
        ("Послезавтра в 17:35 забрать рукопись",#"{"schedule":{"type":"once","day":"tomorrow","time":"17:35"}}"#),
        ("31 апреля 2027 года оформить страховку",#"{"schedule":{"type":"once","day":"today"}}"#),
        ("Завтра в 25:00 забрать рукопись",#"{"schedule":{"type":"once","day":"tomorrow","time":"20:00"}}"#),
        ("Каждую последнюю пятницу отправлять ведомость",#"{"schedule":{"type":"weekly","days":["friday"]}}"#),
        ("Через 95 минут достать тесто",#"{"schedule":{"type":"after","minutes":45}}"#)
    ] {
        do { _ = try typed.resolve(typed.decode(json),source:source,context:context) }
        catch { continue }
        throw LabError("Optimization: wrong model schedule accepted: " + source)
    }
    let sourceCases = [
        ("Купить 3 билета", "Купить 3 билета"),
        ("Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку", "Забрать посылку"),
        ("Каждый четверг и субботу в 19:15 разбирать архив", "Разбирать архив"),
        ("Обсудить план на 2027 год завтра в 10:00", "Обсудить план на 2027 год")
    ]
    for (source,expected) in sourceCases {
        let title=try SourceAction.extract(source:source,locale:context.locale)
        try check(title==expected,"source action preservation: " + source)
    }
    let optFlatGrammar = try await OptimizedFlatContract().grammar(source:"Завтра в 11:10 обсудить смету без будильника и без календаря",context:context)
    let optRoot=optFlatGrammar.components(separatedBy:"\n")[0]
    try check(!optRoot.contains("issues") && !optRoot.contains("weekday"),"supported Flat sources must not invite issues or invented weekday")
    let invalidTypedGrammar=try await typed.grammar(source:"31 апреля 2027 года оформить страховку",context:context)
    let invalidSchedule=invalidTypedGrammar.components(separatedBy:"\n").first { $0.hasPrefix("schedule ::=") } ?? ""
    try check(invalidSchedule.contains("reject") && !invalidSchedule.contains("once"),"impossible source must not generate a repaired typed date")
    for source in ["Позвонить в компанию А","Завтра в 15:20 позвонить в компанию А без будильника"] {
        let title=try SourceAction.extract(source:source,locale:context.locale)
        try check(title=="Позвонить в компанию А","action-final named letter must not be deleted as conjunction")
    }
    for (source,field,value) in [
        ("17 числа каждого месяца передавать показания воды","interval",1),
        ("Каждые 2 недели проверить отчёт","interval",2),
        ("Каждый четверг и субботу в 19:15 разбирать архив","interval",1),
        ("Через десять минут проверить чайник","relativeMinutes",10)
    ] {
        let flatGrammar=try await OptimizedFlatContract().grammar(source:source,context:context)
        let root=flatGrammar.components(separatedBy:"\n")[0]
        let expected=grammarLiteral(grammarLiteral(field) + ":") + " ws " + grammarLiteral(String(value))
        try check(root.contains(expected),"Flat spoken amount must constrain generation: " + field)
    }
    // Grammar binding is not permission to accept a wrong model amount in decoding.
    var wrongMonthlyTrace=ContractTrace()
    do {
        _ = try await OptimizedFlatContract().interpret(json:#"{"title":"Передавать показания воды","repeatUnit":"months","interval":2,"monthDay":17}"#,source:"17 числа каждого месяца передавать показания воды",context:context,trace:&wrongMonthlyTrace)
        throw LabError("Wrong monthly amount accepted")
    } catch is ContractError { }
    for source in ["Каждые 2 недели в 15:00 проверить отчёт","Каждые 3 дня в 09:00 поливать цветы"] {
        let generated=try await typed.grammar(source:source,context:context)
        let schedule=generated.components(separatedBy:"\n").first { $0.hasPrefix("schedule ::=") } ?? ""
        try check(schedule.contains("interval") && !schedule.contains("elapsed"),"calendar interval must not use clockless elapsed branch")
        let elapsed=generated.components(separatedBy:"\n").first { $0.hasPrefix("elapsed ::=") } ?? ""
        try check(!elapsed.contains(sourceStringRule(["days"])) && !elapsed.contains(sourceStringRule(["weeks"])),"elapsed rule must remain minutes/hours only")
    }
    let elapsedGrammar=try await typed.grammar(source:"Каждые 2 часа проверять прибор",context:context)
    let elapsedSchedule=elapsedGrammar.components(separatedBy:"\n").first { $0.hasPrefix("schedule ::=") } ?? ""
    try check(elapsedSchedule.contains("elapsed") && !elapsedSchedule.contains("interval"),"elapsed interval must select only its schema branch")
    print("PASS: source-aware generation and grounding regression checks")
}
