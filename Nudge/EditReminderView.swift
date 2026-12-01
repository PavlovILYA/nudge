import SwiftUI

struct EditReminderView: View {
    @Environment(\.dismiss) private var dismiss
    let reminder: Reminder
    let store: ReminderStore
    let onSnooze: () -> Void
    @AppStorage(CalendarService.destinationKey) private var destinationID = ""
    @State private var confirmingDelete = false
    @State private var title: String
    @State private var date: Date?
    @State private var precision: TaskDatePrecision
    @State private var alarmEnabled: Bool
    @State private var recurrence: RecurrenceRule?
    @State private var sound: AlarmSound
    @State private var calendarEnabled: Bool

    init(reminder: Reminder, store: ReminderStore, enableAlarmOnOpen: Bool = false, onSnooze: @escaping () -> Void) {
        self.reminder = reminder
        self.store = store
        self.onSnooze = onSnooze
        _title = State(initialValue: reminder.title)
        _recurrence = State(initialValue: reminder.recurrence)
        let needsNewTime = enableAlarmOnOpen && reminder.datePrecision == .time && (reminder.scheduledAt.map { $0 <= .now } ?? true)
        _date = State(initialValue: needsNewTime ? Date.now.addingTimeInterval(3600) : reminder.scheduledAt)
        _precision = State(initialValue: reminder.datePrecision)
        _alarmEnabled = State(initialValue: reminder.completedAt == nil && (enableAlarmOnOpen || (reminder.alarmEnabled && (store.activeAlarmDate(for: reminder) != nil || store.isAlerting(reminder) || reminder.alarmNeedsUpdate == true))))
        _sound = State(initialValue: reminder.sound)
        _calendarEnabled = State(initialValue: reminder.calendarEnabled == true)
    }

    private var canSave: Bool {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !(precision == .day && recurrence?.isElapsedInterval == true),
              !alarmEnabled || precision == .time else { return false }
        if date == reminder.scheduledAt && precision == reminder.datePrecision && recurrence == reminder.recurrence {
            // Existing overdue deadlines remain editable without changing their date.
            if !alarmEnabled || reminder.alarmDisabled != true { return true }
        }
        do {
            try TaskDateRules.validate(date: date, precision: precision, alarmEnabled: alarmEnabled, now: .now,
                timeZone: reminder.dateTimeZoneID.flatMap(TimeZone.init(identifier:)) ?? .current)
            if let recurrence { guard let date else { return false }; _ = try recurrence.first(anchor: date) }
            return true
        } catch { return false }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Task title", text: $title, axis: .vertical)
                    TaskScheduleFields(date: $date, alarmEnabled: $alarmEnabled, canEnableAlarm: reminder.completedAt == nil, precision: $precision, enablesAlarmWithTime: alarmEnabled, timeZone: reminder.dateTimeZoneID.flatMap(TimeZone.init(identifier:)) ?? .current)
                    RecurrencePicker(rule: $recurrence, date: $date)
                    if reminder.recurrence != nil, let next = reminder.nextOccurrenceAt {
                        LabeledContent("Next occurrence") { Text(next, format: .dateTime.month().day().hour().minute()) }
                    }
                    Picker("Reminder sound", selection: $sound) {
                        ForEach(AlarmSound.allCases) { Text($0.title).tag($0) }
                    }
                } footer: {
                    Text("Changing the task time updates its Calendar event. Snooze changes only the next alarm.")
                }
                SoundDetails(sound: sound)
                CalendarTaskToggle(enabled: $calendarEnabled, hasExistingLink: reminder.calendarEventID != nil, hasDate: date != nil)
                CalendarTaskStatus(reminder: reminder, store: store)
                if reminder.completedAt == nil {
                    Section {
                        Button("Done", systemImage: "checkmark.circle") {
                            if store.finishSeries(reminder) { dismiss() }
                        }
                        if reminder.recurrence != nil {
                            Button("Finish series", role: .destructive) { if store.finishSeries(reminder) { dismiss() } }
                        }
                        if store.isAlerting(reminder) { Button("Actions", systemImage: "ellipsis.circle", action: onSnooze) }
                        if reminder.alarmDisabled != true {
                            Button("Turn off alarm", systemImage: "alarm.waves.left.and.right.slash") {
                                store.disableAlarm(reminder)
                                alarmEnabled = reminder.alarmDisabled != true
                            }
                        }
                    } header: { Text("Task actions") } footer: {
                        Text("Actions apply to the saved task. Use Save to apply changes in this form.")
                    }
                } else {
                    Label("Completed", systemImage: "checkmark.circle")
                }
                if !reminder.completedOccurrences.isEmpty {
                    DisclosureGroup("Completed occurrences") {
                        ForEach(reminder.completedOccurrences.reversed(), id: \.id) { item in
                            Text(item.completedAt, format: .dateTime.month().day().year().hour().minute())
                        }
                    }
                }
                Section {
                    Button("Delete task", role: .destructive) { confirmingDelete = true }
                }
                if let error = store.errorMessage { Text(error).foregroundStyle(.red) }
                if store.isBusy { ProgressView("Saving and scheduling…") }
            }
            .navigationTitle("Edit task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        Task {
                            if await store.edit(id: reminder.id, title: title, date: date, sound: sound,
                                calendarEnabled: calendarEnabled, calendarID: destinationID.isEmpty ? nil : destinationID, alarmEnabled: alarmEnabled, recurrence: recurrence, datePrecision: precision) { dismiss() }
                        }
                    }.disabled(!canSave)
                }
            }
            .confirmationDialog("Delete task?", isPresented: $confirmingDelete, titleVisibility: .visible) {
                Button("Delete task and linked event", role: .destructive) {
                    if store.delete(reminder) { dismiss() }
                }
                if reminder.calendarEventID != nil || reminder.calendarEventDate != nil {
                    Button("Delete task only", role: .destructive) {
                        if store.delete(reminder, keepCalendarEvent: true) { dismiss() }
                    }
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("The alarm is cancelled in either case. Deleting only the task leaves Calendar unchanged, even if the linked event cannot be found.")
            }
            .onChange(of: date) { _, value in
                if value != nil && precision == .none { precision = .day; date = TaskDateRules.normalized(value, precision: .day) }
            }
            .onChange(of: reminder.completedAt) { _, completed in if completed != nil { alarmEnabled = false } }
            .onChange(of: reminder.alarmDisabled) { _, disabled in if disabled == true { alarmEnabled = false } }
            .disabled(store.isBusy)
            .interactiveDismissDisabled(store.isBusy)
        }
    }
}
