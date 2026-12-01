import SwiftUI

struct CreateReminderView: View {
    @Environment(\.dismiss) private var dismiss
    let store: ReminderStore
    @AppStorage(AlarmSound.preferenceKey) private var defaultSound: AlarmSound = AlarmSound.newReminderDefault
    @AppStorage(CalendarService.destinationKey) private var calendarID = ""
    @State private var calendarEnabled = false
    @State private var soundOverride: AlarmSound?
    @State private var title = ""
    @State private var date: Date?
    @State private var precision: TaskDatePrecision = .none
    @State private var calendarAvailable = false
    @State private var calendarOverride: Bool?
    @State private var alarmEnabled = false
    @State private var recurrence: RecurrenceRule?

    var body: some View {
        NavigationStack {
            Form {
                TextField("Task title", text: $title, axis: .vertical)
                TaskScheduleFields(date: $date, alarmEnabled: $alarmEnabled, precision: $precision)
                RecurrencePicker(rule: $recurrence, date: $date)
                DisclosureGroup("Sound and Calendar") {
                    Picker("Reminder sound", selection: $soundOverride) {
                        Text("Use default (\(defaultSound.title))").tag(AlarmSound?.none)
                        ForEach(AlarmSound.allCases) { sound in Text(sound.title).tag(Optional(sound)) }
                    }
                    SoundDetails(sound: soundOverride ?? defaultSound, compact: true)
                    CalendarTaskToggle(enabled: Binding(get: { calendarEnabled }, set: { calendarEnabled = $0; calendarOverride = $0 }), hasExistingLink: false, compact: true)
                }
                if let error = store.errorMessage {
                    Text(error).foregroundStyle(.red)
                }
                if store.isBusy { ProgressView("Saving and scheduling…") }
            }
            .task {
                let calendar = CalendarService.live
                calendarAvailable = calendar.hasAccess() && calendar.destinations().contains { $0.id == calendarID }
                updateCalendarDefault()
            }
            .onChange(of: date) { _, value in
                if value != nil && precision == .none { precision = .day; date = TaskDateRules.normalized(value, precision: .day) }
                updateCalendarDefault()
            }
            .navigationTitle("New task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }.disabled(store.isBusy)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Create") {
                        Task {
                            store.errorMessage = nil
                            if await store.create(title: title, date: date, sound: soundOverride ?? defaultSound, calendarEnabled: calendarEnabled, calendarID: calendarID.isEmpty ? nil : calendarID, alarmEnabled: alarmEnabled, recurrence: recurrence, datePrecision: precision) { dismiss() }
                        }
                    }
                    .disabled(store.isBusy || !canCreate)
                }
            }
            .disabled(store.isBusy)
            .interactiveDismissDisabled(store.isBusy)
        }
    }
    private var canCreate: Bool {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !(precision == .day && recurrence?.isElapsedInterval == true) else { return false }
        do {
            try TaskDateRules.validate(date: date, precision: precision, alarmEnabled: alarmEnabled, now: .now)
            if let recurrence { guard let date else { return false }; _ = try recurrence.first(anchor: date) }
            return true
        } catch { return false }
    }

    private func updateCalendarDefault() {
        calendarEnabled = TaskDateRules.defaults(date: date, precision: precision, calendar: calendarOverride, calendarAvailable: calendarAvailable).calendar
    }
}

/// Shared optional deadline controls. Date-only tasks never invent an alarm time.
struct TaskScheduleFields: View {
    @Binding var date: Date?
    @Binding var alarmEnabled: Bool
    var canEnableAlarm = true
    var precision: Binding<TaskDatePrecision>? = nil

    private var currentPrecision: TaskDatePrecision { precision?.wrappedValue ?? (date == nil ? .none : .time) }

    var body: some View {
        Group {
            if date != nil {
                DatePicker("When", selection: Binding(get: { date ?? .now }, set: { date = $0 }),
                    displayedComponents: currentPrecision == .day ? [.date] : [.date, .hourAndMinute])
                Toggle("Include time", isOn: Binding(get: { currentPrecision == .time }, set: { includesTime in
                    precision?.wrappedValue = includesTime ? .time : .day
                    if !includesTime { date = TaskDateRules.normalized(date, precision: .day); alarmEnabled = false }
                    else { alarmEnabled = true }
                }))
                Button("Remove date", systemImage: "calendar.badge.minus") {
                    precision?.wrappedValue = .none
                    date = nil
                    alarmEnabled = false
                }
            } else {
                Button("Add date", systemImage: "calendar.badge.plus") {
                    precision?.wrappedValue = .day
                    date = precision == nil ? .now.addingTimeInterval(3600) : TaskDateRules.normalized(.now, precision: .day)
                }
            }
            Toggle("Alarm", isOn: $alarmEnabled).disabled(!canEnableAlarm)
            if alarmEnabled, currentPrecision != .time {
                Text("Include a time to enable an alarm.").font(.footnote).foregroundStyle(.orange)
            } else if alarmEnabled, (date.map { $0 <= .now } ?? true) {
                Text("Choose a date and time in the future.").font(.footnote).foregroundStyle(.orange)
            }
        }
    }
}
