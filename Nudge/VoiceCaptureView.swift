import AVFoundation
import OSLog
import SwiftUI

struct VoiceCaptureView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    let store: ReminderStore
    let onOpenTask: (UUID) -> Void
    private let interpreter: (any ReminderInterpreter)?
    @AppStorage(AlarmSound.preferenceKey) private var defaultSound: AlarmSound = AlarmSound.newReminderDefault
    @AppStorage(LLMSampling.preferenceKey) private var sampling: LLMSampling = .greedy
    @AppStorage(CalendarService.destinationKey) private var calendarID = ""
    @State private var speech = SpeechTranscriptionService()
    @State private var creation = VoiceCreation()
    @State private var input = VoiceTextBuffer()
    @State private var voiceSession: UUID?
    @FocusState private var editingText: Bool
    @State private var confirmingClear = false
    @State private var showingSettings = false
    @State private var proposal: ReminderDraft?
    @State private var modelStore = LocalModelStore.shared
    @State private var editingSource = false
    @State private var analysisRequest = 0
    @State private var analysisSource: String?
    @State private var analysisDiagnostic: LLMDiagnostic?
    @State private var useRuleBased = false
    @State private var replaceFieldsOnSuccess = false
    @State private var confirmReanalysis = false
    @State private var pendingRuleBased = false
    @State private var fields = VoiceTaskFields()
    @State private var soundOverride: AlarmSound?
    @State private var interpreting = false
    @State private var interpretationVersion = 0
    @State private var attemptedAutoStart = false
    @State private var errorMessage: String?
    private let logger = Logger(subsystem: "com.pavlovilya.nudge", category: "VoiceTiming")

    init(store: ReminderStore, interpreter: (any ReminderInterpreter)? = nil, onOpenTask: @escaping (UUID) -> Void) {
        self.store = store
        self.interpreter = interpreter
        self.onOpenTask = onOpenTask
    }

    var body: some View {
        NavigationStack {
            Form {
                if let id = creation.createdID { savedContent(id) }
                else {
                    if speech.isBusy || proposal == nil || editingSource { requestEditor }
                    else {
                        Section {
                            TextField("Task title", text: Binding(get: { fields.title }, set: { fields.editTitle($0) }), axis: .vertical).font(.headline).disabled(interpreting)
                            HStack {
                                Button("Edit source phrase", systemImage: "text.alignleft") { editingSource = true }
                                Button("Analyze text again", systemImage: "sparkles") { requestAnalysis() }.disabled(interpreting)
                            }.buttonStyle(.borderless)
                            Button("Continue dictation", systemImage: "mic") { Task { await startRecording() } }.disabled(!speech.canRecord)
                        }
                    }
                    if speech.isBusy { recordingContent }
                    else { reviewContent.disabled(interpreting) }
                    if let error = speech.errorMessage { Text(error).foregroundStyle(.orange) }
                    if let errorMessage {
                        Text(errorMessage).foregroundStyle(.red)
                        Button("Enter parameters manually") { manualDraft() }
                        Button("Use rule-based parsing") { requestAnalysis(ruleBased: true) }
                    }
                    if let error = store.errorMessage { Text(error).foregroundStyle(.red) }
                }
            }
            .disabled(creation.isSaving)
            .navigationTitle("Voice reminder")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() }.disabled(creation.isSaving) } }
            .interactiveDismissDisabled(creation.isSaving || store.isBusy)
            .task {
                await speech.prepare()
                autoStartIfAllowed()
            }
            // One explicit revision per settled recording or re-analysis tap.
            // Editing source cancels this task without running inference per character.
            .task(id: analysisRequest) {
                guard let source = analysisSource else { return }
                await interpret(source: source)
            }
            .onChange(of: speech.text) { _, value in
                guard value == speech.text else { return }
                if let voiceSession { input.update(value, session: voiceSession) }
            }
            .onChange(of: speech.isBusy) { _, busy in
                guard busy == speech.isBusy else { return }
                if busy {
                    cancelAnalysis(reason: "dictation_started")
                    errorMessage = nil
                } else { finishDictation() }
            }
            .onChange(of: transcript) { _, value in
                if value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    cancelAnalysis(reason: "text_cleared")
                    proposal = nil
                }
            }
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { autoStartIfAllowed() }
                else if phase == .background || speech.phase == .recording || speech.phase == .finalizing {
                    cancelAnalysis(reason: "app_backgrounded")
                    speech.interrupt()
                    Task { await LLMDiagnostics.shared.unloadModel() }
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: AVAudioSession.interruptionNotification).receive(on: RunLoop.main)) { _ in speech.interrupt() }
            .onReceive(NotificationCenter.default.publisher(for: AVAudioSession.routeChangeNotification).receive(on: RunLoop.main)) { notification in
                let raw = notification.userInfo?[AVAudioSessionRouteChangeReasonKey] as? UInt
                let reason = raw.flatMap(AVAudioSession.RouteChangeReason.init(rawValue:))
                if speech.phase == .recording, SpeechCallbacks.shouldInterruptRecording(for: reason) { speech.interrupt() }
            }
            .sheet(isPresented: $showingSettings, onDismiss: { Task { await speech.prepare() } }) { SoundSettingsView() }
            .confirmationDialog("Clear the full request?", isPresented: $confirmingClear, titleVisibility: .visible) {
                Button("Clear text", role: .destructive) {
                    cancelAnalysis(reason: "text_cleared")
                    speech.cancel(clearText: true); voiceSession = nil; input.edit("")
                    fields = VoiceTaskFields(); proposal = nil
                }
                Button("Cancel", role: .cancel) {}
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.didReceiveMemoryWarningNotification).receive(on: RunLoop.main)) { _ in
                LLMDiagnostics.shared.handleMemoryWarning()
            }
            .confirmationDialog("Replace reviewed parameters?", isPresented: $confirmReanalysis, titleVisibility: .visible) {
                Button("Analyze and replace on success") { performAnalysis(ruleBased: pendingRuleBased, explicit: true) }
                Button("Cancel", role: .cancel) { }
            } message: { Text("A successful analysis replaces the reviewed title, date, alarm, repetition and Calendar settings. Errors keep your current values.") }
            .onDisappear {
                cancelAnalysis(reason: "screen_closed")
                speech.cancel(clearText: true); voiceSession = nil
                Task { await LLMDiagnostics.shared.unloadModel() }
            }
        }
    }

    private var recordingContent: some View {
        Section {
            if speech.phase == .recording {
                Label("Recording", systemImage: "mic.fill").foregroundStyle(.red).symbolEffect(.pulse)
            } else {
                ProgressView(speech.phase == .preparing ? String(localized: "Getting ready…") : String(localized: "Finishing recording…"))
            }
            if speech.phase == .recording {
                Button { speech.stop() } label: {
                    Label("Stop recording", systemImage: "stop.circle.fill").frame(maxWidth: .infinity, minHeight: 44)
                }
                .buttonStyle(.borderedProminent).controlSize(.large)
            }
        }
    }

    @ViewBuilder private var reviewContent: some View {
        if interpreting { ProgressView("Processing…") }
        if let proposal {
            Section {
                TaskScheduleFields(date: Binding(get: { fields.date }, set: { fields.editDate($0, calendarAvailable: calendarAvailable) }), alarmEnabled: Binding(get: { fields.alarmEnabled }, set: { fields.editAlarm($0) }), precision: Binding(get: { fields.datePrecision }, set: { fields.editPrecision($0) }), enablesAlarmWithTime: fields.enablesAlarmWithTime, timeZone: fields.dateTimeZoneID.flatMap(TimeZone.init(identifier:)) ?? .current)
                RecurrencePicker(rule: Binding(get: { fields.recurrence }, set: { fields.editRecurrence($0) }), date: Binding(get: { fields.date }, set: { fields.editDate($0, calendarAvailable: calendarAvailable) }))
                if proposal.warnings.contains(.unsupportedRecurrence) {
                    Text("Choose repetition manually; the current parser does not infer repeat rules.").font(.footnote).foregroundStyle(.orange)
                } else if proposal.warnings.contains(.ambiguous) {
                    Text("Check the title and time.").font(.footnote).foregroundStyle(.orange)
                }
            }
            Section {
                Button {
                    let draft = fields.draft(text: transcript.trimmingCharacters(in: .whitespacesAndNewlines), title: fields.title, warnings: proposal.warnings)
                    Task { await create(draft) }
                } label: {
                    HStack {
                        if creation.isSaving { ProgressView() }
                        Text("Create").font(.headline)
                    }.frame(maxWidth: .infinity, minHeight: 44)
                }
                .buttonStyle(.borderedProminent).controlSize(.large)
                .disabled(!fields.draft(text: transcript, title: fields.title).canCreate(now: .now, alarmEnabled: fields.alarmEnabled) || speech.isBusy || interpreting || creation.isSaving || store.isBusy || editingSource || errorMessage != nil || !proposal.isCurrent(for: transcript))

            }
            Section {
                DisclosureGroup {
                    Picker("Reminder sound", selection: $soundOverride) {
                        Text("Use default (\(defaultSound.title))").tag(AlarmSound?.none)
                        ForEach(AlarmSound.allCases) { Text($0.title).tag(Optional($0)) }
                    }
                    CalendarTaskToggle(enabled: Binding(get: { fields.calendarEnabled }, set: { fields.editCalendar($0) }), hasExistingLink: false, compact: true, hasDate: fields.date != nil)
                    if (soundOverride ?? defaultSound) == .experimentalVibrationOnly {
                        Text(AlarmSound.experimentalWarning).font(.footnote).foregroundStyle(.secondary)
                    }
                } label: {
                    VStack(alignment: .leading) {
                        Text("Sound and Calendar")
                        Text((soundOverride ?? defaultSound).title).font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
        }
    }

    private var calendarAvailable: Bool {
        CalendarService.live.hasAccess() && CalendarService.live.destinations().contains { $0.id == calendarID } && CalendarService.preferredDefault()
    }

    private var transcript: String { input.text }

    private var requestEditor: some View {
        Section {
            TextField("Source phrase", text: Binding(get: { input.text }, set: { value in
                guard !speech.isBusy, value != input.text else { return }
                input.edit(value); voiceSession = nil
                cancelAnalysis(reason: "source_edited")
            }), axis: .vertical)
                .lineLimit(3...12).focused($editingText).disabled(speech.isBusy).accessibilityLabel("Source phrase")
            HStack {
                Button { Task { await startRecording() } } label: { Label("Continue dictation", systemImage: "mic") }
                    .disabled(speech.isBusy || !speech.canRecord)
                Spacer()
                Button { confirmingClear = true } label: { Label("Clear text", systemImage: "trash") }
                    .disabled(speech.isBusy || input.text.isEmpty)
            }.buttonStyle(.borderless)
            if !speech.isBusy {
                if proposal?.isCurrent(for: transcript) == true { Button("Back to result") { editingSource = false } }
                Button("Analyze text again") { requestAnalysis() }.disabled(interpreting || transcript.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                if modelStore.installedURL == nil {
                    Text("Install the local model in Settings for intelligent parsing. Rule-based parsing remains available.").font(.footnote).foregroundStyle(.secondary)
                    Button("Local AI settings", systemImage: "gearshape") { showingSettings = true }
                }
            }
            if !speech.canRecord {
                Button("Open recognition settings", systemImage: "gearshape") { showingSettings = true }
            }
        }
    }

    private func finishDictation() {
        guard let voiceSession else { return }
        input.update(speech.text, session: voiceSession)
        input.finish(session: voiceSession)
        self.voiceSession = nil
        requestAnalysis(explicit: false)
    }

    private func savedContent(_ id: UUID) -> some View {
        Section {
            Label("Task saved", systemImage: "checkmark.circle.fill").foregroundStyle(.green)
            if let task = try? store.reminder(id: id) {
                Text(task.title).font(.headline)
                if let date = task.scheduledAt { Text(date, format: .dateTime.month().day().hour().minute()) }
                if let error = task.calendarError { Text(error).foregroundStyle(.orange) }
            }
            if let error = store.errorMessage { Text(error).foregroundStyle(.orange) }
            Button("Open task") { onOpenTask(id) }
            Button("Close") { dismiss() }
        }
    }

    static func interpretationSource(text: String, isCapturing: Bool, hasCreatedTask: Bool) -> String? {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return isCapturing || hasCreatedTask || text.isEmpty ? nil : text
    }

    private func startRecording() async {
        guard !speech.isBusy, !creation.isSaving, speech.canRecord else { return }
        editingText = false
        editingSource = true
        cancelAnalysis(reason: "continued_dictation")
        voiceSession = input.begin()
        await speech.start()
        if !speech.isBusy { finishDictation() }
    }

    private func autoStartIfAllowed() {
        guard !attemptedAutoStart, scenePhase == .active, speech.canRecord else { return }
        attemptedAutoStart = true
        if speech.permissionsGranted { Task { await startRecording() } }
    }

    private func interpret(source: String) async {
        // A cancelled SwiftUI task may begin after a replacement was queued.
        // It must not increment the version and invalidate that newer attempt.
        guard !Task.isCancelled, source == transcript.trimmingCharacters(in: .whitespacesAndNewlines) else { return }
        // Apply only to this source revision; explicit field edits always win.
        interpretationVersion += 1
        let version = interpretationVersion
        guard !speech.isBusy, creation.createdID == nil, !transcript.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            interpreting = false
            if transcript.isEmpty { proposal = nil }
            return
        }
        interpreting = true
        defer { if version == interpretationVersion { interpreting = false; analysisDiagnostic = nil } }
        var ruleDiagnostic: LLMDiagnostic?
        do {
            guard !Task.isCancelled else { return }
            var calendar = Calendar(identifier: .gregorian)
            calendar.timeZone = .current
            let context = InterpretationContext(now: .now, calendar: calendar, timeZone: .current, locale: Locale(identifier: "ru_RU"),
                defaultSoundID: defaultSound.rawValue, calendarEnabled: calendarAvailable, calendarID: calendarID.isEmpty ? nil : calendarID)
            let start = ContinuousClock.now
            let selected: any ReminderInterpreter
            if let interpreter { selected = interpreter }
            else if let url = modelStore.installedURL, !useRuleBased {
                let sampling = sampling
                selected = LocalLLMInterpreter(nativeRun: { system, user, grammar, attemptID in
                    try await LlamaRuntime.shared.generateResult(modelURL: url, system: system, user: user, grammar: grammar, sampling: sampling, attemptID: attemptID)
                }, publish: { report in await LLMDiagnostics.shared.record(report) }, sampling: sampling, trigger: replaceFieldsOnSuccess ? "explicit_reanalysis" : "dictation", attempt: analysisDiagnostic)
            } else {
                selected = RuleBasedInterpreter()
                var report = analysisDiagnostic ?? LLMDiagnostic(); report.captureSource(source); report.trigger = replaceFieldsOnSuccess ? "explicit_reanalysis" : "dictation"; report.engine = "Rule-based"; report.stage = .semanticValidation; report.metrics.sampler = "not_applicable"
                if RuleBasedInterpreter.normalizedTranscript(source) != source { report.normalizations.append("transcript_clock_spacing_normalized") }
                ruleDiagnostic = report; LLMDiagnostics.shared.record(report)
            }
            let draft = try await selected.interpret(text: source, context: context)
            try Task.checkCancellation()
            guard !Task.isCancelled, version == interpretationVersion, source == transcript.trimmingCharacters(in: .whitespacesAndNewlines) else { return }
            if draft.warnings.contains(.pastDate) { throw LLMReminderIntent.IntentError.past }
            if draft.warnings.contains(.missingTitle) { throw LLMReminderIntent.IntentError.missingTitle }
            if draft.warnings.contains(.invalidDate) { throw LLMReminderIntent.IntentError.invalidDate }
            if draft.warnings.contains(.unsupportedRecurrence) { throw LLMReminderIntent.IntentError.recurrence }
            if draft.warnings.contains(.ambiguous) { throw LLMReminderIntent.IntentError.clarify }
            if var report = ruleDiagnostic {
                report.stage = .success; report.finish(.success); report.validationMS = LLMMetrics.milliseconds(since: start)
                LLMDiagnostics.shared.record(report)
            }
            proposal = draft
            fields.apply(draft, calendarAvailable: calendarAvailable, replacingReviewedFields: replaceFieldsOnSuccess)
            editingSource = false
            errorMessage = nil
            let elapsed = start.duration(to: .now).components
            logger.info("interpretation_ms=\(Double(elapsed.seconds) * 1000 + Double(elapsed.attoseconds) / 1e15, privacy: .public)")
        } catch is CancellationError {
            if var report = ruleDiagnostic { report.errorCode = "cancelled"; report.finish(.cancelled); LLMDiagnostics.shared.record(report) }
        }
        catch {
            guard !Task.isCancelled, version == interpretationVersion, source == transcript.trimmingCharacters(in: .whitespacesAndNewlines) else { return }
            if var report = ruleDiagnostic {
                report.errorCode = (error as? LLMReminderIntent.IntentError)?.code ?? "rule_based_failed"
                report.reason = report.errorCode; report.finish(.failed); LLMDiagnostics.shared.record(report)
            }
            errorMessage = (error as? LocalizedError)?.errorDescription ?? String(localized: "Could not interpret the phrase. Edit the text or enter the title and time manually.")
        }
    }

    private func requestAnalysis(ruleBased: Bool = false, explicit: Bool = true) {
        guard !interpreting else { return }
        if explicit, fields.hasManualEdits {
            pendingRuleBased = ruleBased; confirmReanalysis = true
        } else { performAnalysis(ruleBased: ruleBased, explicit: explicit) }
    }
    private func performAnalysis(ruleBased: Bool, explicit: Bool) {
        guard !interpreting, !speech.isBusy, scenePhase == .active,
              let source = Self.interpretationSource(text: transcript, isCapturing: false, hasCreatedTask: creation.createdID != nil) else { return }
        useRuleBased = ruleBased; replaceFieldsOnSuccess = explicit
        interpretationVersion += 1
        analysisSource = source
        var attempt = LLMDiagnostic(); attempt.captureSource(source)
        attempt.trigger = explicit ? "explicit_reanalysis" : "dictation"
        attempt.engine = modelStore.installedURL != nil && !ruleBased ? "Local LLM" : "Rule-based"
        attempt.metrics.sampler = attempt.engine == "Local LLM" ? sampling.rawValue : "not_applicable"
        if attempt.engine == "Rule-based" { attempt.stage = .semanticValidation }
        analysisDiagnostic = attempt
        LLMDiagnostics.shared.record(attempt) // Persist the request even if .task is cancelled before entering the interpreter.
        interpreting = true; errorMessage = nil
        analysisRequest += 1
    }

    private func cancelAnalysis(reason: String) {
        if let attempt = analysisDiagnostic {
            var report = LLMDiagnostics.shared.last.flatMap { $0.id == attempt.id ? $0 : nil } ?? attempt
            if report.status == .running {
                report.errorCode = reason; report.technicalReason = reason; report.reason = reason
                report.cancellationReason = reason; report.cancelRequestedOn = .now
                report.metrics.runtimeState = .cancelling; report.finish(.cancelled)
                LLMDiagnostics.shared.record(report)
            }
        }
        analysisDiagnostic = nil; analysisSource = nil
        analysisRequest += 1; interpretationVersion += 1; interpreting = false
    }

    private func manualDraft() {
        cancelAnalysis(reason: "manual_entry")
        let draft = ReminderDraft(sourceText: transcript.trimmingCharacters(in: .whitespacesAndNewlines), title: transcript, date: nil, warnings: [], alarmEnabled: false, calendarEnabled: false)
        proposal = draft; fields.apply(draft, calendarAvailable: calendarAvailable); editingSource = false; errorMessage = nil
    }

    private func create(_ draft: ReminderDraft) async {
        guard !speech.isBusy, !creation.isSaving, !store.isBusy else { return }
        interpretationVersion += 1 // Invalidate interpretation queued before Create.
        interpreting = false
        speech.cancel()
        let sound = soundOverride ?? defaultSound
        let enabled = draft.calendarEnabled ?? fields.calendarEnabled
        let destination = calendarID.isEmpty ? nil : calendarID
        do {
            let start = ContinuousClock.now
            let id = try await creation.confirm(draft: draft, now: .now) { title, date in
                if await store.create(title: title, date: date, sound: sound, calendarEnabled: enabled, calendarID: destination, alarmEnabled: draft.alarmEnabled, recurrence: draft.recurrence, preserveTitleWhitespace: true, datePrecision: draft.datePrecision, timeZoneID: draft.dateTimeZoneID) {
                    return store.lastCreatedID
                }
                return nil
            }
            if id != nil { speech.cancel(clearText: true); voiceSession = nil; input.edit(""); proposal = nil }
            let elapsed = start.duration(to: .now).components
            logger.info("creation_ms=\(Double(elapsed.seconds) * 1000 + Double(elapsed.attoseconds) / 1e15, privacy: .public)")
        } catch { errorMessage = String(localized: "Check the task title and choose a future date and time.") }
    }
}
