import Foundation

func runSemanticFlatTests(root: URL) async throws {
    let source = try JSONDecoder().decode(Dataset.self,from:Data(contentsOf:root.appendingPathComponent("Datasets/full-regression-67/dataset.json")))
    let context = try source.cases[0].context()
    let contract = SemanticFlatContract()
    func resolve(_ json: String) async throws -> ReminderDraft {
        var trace = ContractTrace()
        return try await contract.interpret(json:json,source:"fixture source is not parsed",context:context,trace:&trace)
    }
    let a = try await contract.grammar(source:source.cases[0].text,context:context)
    let b = try await contract.grammar(source:source.cases.last!.text,context:context)
    guard a == b else { throw LabError("Semantic grammar must be source independent") }
    let title = "Произвольное название 42"
    let draft = try await resolve(#"{"title":"Произвольное название 42","dayOffset":1,"hour":12,"minute":35,"alarm":false}"#)
    guard draft.title == title, draft.alarmEnabled == false else { throw LabError("Model title/preference overwritten") }
    let undated = try await resolve(#"{"title":"Проверить прибор"}"#)
    guard undated.date == nil, !undated.alarmEnabled else { throw LabError("Invented schedule") }
    let invalid = [
        #"{"title":"X","relativeMinutes":15,"hour":10,"minute":0}"#,
        #"{"title":"X","dayOffset":1,"month":12,"day":2}"#,
        #"{"title":"X","alarm":true}"#,
        #"{"title":"X","dayOffset":1,"alarm":true}"#,
        #"{"title":"X","year":2027,"month":2,"day":30}"#,
        #"{"title":"X","repeatUnit":"weekdays","interval":1,"weekdays":[8]}"#,
        #"{"title":"X","repeatUnit":"days","interval":0}"#,
        #"{"title":"X","repeatUnit":"days","interval":1,"monthDay":4}"#,
        #"{"title":"X","hour":24,"minute":0}"#,
        #"{"title":"X","minute":10}"#,
        #"{"title":"X","alarm":null}"#,
        #"{"title":"X","title":"Y"}"#,
        #"{"title":"X","outcome":"reject","reason":"date_invalid"}"#,
        #"{"outcome":"clarify","reason":"nonsense"}"#,
        #"{"title":"X","unknown":true}"#
    ]
    for json in invalid {
        do { _ = try await resolve(json); throw LabError("Semantic invalid output accepted: " + json) }
        catch is LabError { throw LabError("Semantic invalid output accepted: " + json) }
        catch { }
    }
    do { _ = try await resolve(#"{"outcome":"clarify","reason":"request_incomplete"}"#);throw LabError("Refusal created task") }
    catch let error as ContractError { guard error.code == "request_incomplete" else { throw error } }
    let weekly = try await resolve(#"{"title":"X","hour":12,"minute":0,"repeatUnit":"weekdays","interval":1,"weekdays":[1,6]}"#)
    guard weekly.recurrence?.weekdays == [1,6] else { throw LabError("Weekday numbering changed") }
    print("PASS: semantic Flat strict decoder, business rules and source-independent grammar")
}
