# Held-out v3 oracle notes — sealed until prompt freeze

This dataset has 16 newly written Russian commands: 8 valid tasks and 8 semantic rejections. It is separate from the original 51-case regression dataset. Do not inspect its text, fixture payloads, or goldens while developing v3 prompts or grammars. Freeze prompts before the first generation, use the same dataset for all three native runs, and inspect results only after generation. No inference or Swift compilation was used to author or validate these files.

The `contract: flat-0.6.0.6` label identifies the shared oracle schema, not the native contract being measured. IDs and fixture keys all have the `heldout_` prefix. All cases share `now=2026-12-01T09:00:00Z`, Gregorian Europe/Moscow (UTC+03), ru_RU, and an available calendar. This is Tuesday 1 December at local noon. No daylight saving boundary is involved.

## Independent expected values

Goldens were fixed from the commands and production domain semantics, not from interpreter outputs or successful fixture runs. Relevant source: `Nudge/TaskDateRules.swift` (day precision, wall times, defaults and past-date validation), `Nudge/RecurrenceRule.swift` (elapsed hours, Foundation weekdays and monthly day rules), and the lab's Dataset.swift and contract calendar/preferences types (snapshot/error representation). Existing contract source contains existing prompts; these were not used as examples to generate held-out wording. No v3 prompt or grammar was supplied to the author.

The valid titles preserve the action and remove schedule and preference clauses. UTC values were calculated manually by subtracting three hours from local wall times; elapsed minutes/hours add directly to the fixed UTC instant. A Python datetime fixed-offset cross-check verifies the arithmetic independently of Swift.

- v01: no temporal condition, hence nil date, none precision, no alarm or calendar.
- v02: local 12 January 2027 at midnight is 11 January 21:00Z; day precision, no default alarm, explicit calendar enabled.
- v03: tomorrow is local 2 December; 16:25 becomes 13:25Z. Both controls explicitly disabled.
- v04: today's 07:40 has passed; a clock without a day chooses tomorrow, hence 2 December 04:40Z.
- v05: 95 elapsed minutes after 09:00Z is 10:35Z on 1 December.
- v06: next selected day after Tuesday is Thursday 3 December; 19:15 becomes 16:15Z. Foundation weekday numbers are Thursday=5 and Saturday=7, with interval 1.
- v07: next numbered monthly day is local 17 December midnight, or 16 December 21:00Z; months interval 1, monthDay 17, day precision.
- v08: three elapsed hours after 09:00Z is 12:00Z; hours interval 3. Calendar explicitly disabled.

Timed tasks default alarm on. Dated tasks default calendar on when available. Day precision defaults alarm off. A recurrence needs an initial date and retains the explicitly selected unit/interval/day set.

## Rejection taxonomy

Allowed codes follow the existing regression dataset and lab semantic-code comparison. A rejection oracle requires an actual semantic rejection with an allowed code; malformed JSON, ungrounded spans, omitted conditions, empty output, or arbitrary resolver failures do not count as correct rejection.

- `date_invalid`: impossible calendar day or invalid wall clock (r01, r02). Do not roll invalid dates or 24:10 forward.
- `date_past`: explicit past local clock/day (r03, r04). Explicit dates do not use the unanchored-clock rollover rule.
- `request_incomplete` / `model_reported_issues`: unresolved alternative dates (r05). There is no unique requested day.
- `parameters_conflict` / `request_incomplete`: simultaneous elapsed and incompatible absolute schedule (r06). Neither condition may be silently dropped.
- `parameters_conflict` / `request_incomplete` / `model_reported_issues`: directly opposed explicit alarm settings (r07). These permit the existing lab's differing semantic reporting channels, not a preferred alarm value.
- `request_incomplete` / `recurrence_unsupported` / `model_reported_issues`: ordinal last-weekday recurrence unavailable in the domain's simple weekday/interval/month-day rules (r08).

The three `Fixtures/heldout-v3-{flat,typed,spans}.json` catalogs are manually authored canonical annotations. They exist for fixture-reference validation and optional fixture diagnostics only. They are never model outputs, evidence of model accuracy, native fallback, or a mechanism to rewrite expected results. Each native run must load its own overlay catalog while retaining this identical dataset. Invalid date/clock fixture values deliberately preserve the invalid request for semantic rejection rather than substituting a valid date. A fixture decoder rejection for a semantic invalid value does not make an invalid task into a successful draft.

Do not change the dataset or goldens in response to native results. Record any subsequently discovered oracle defect explicitly, with its independent domain justification and a new freeze hash.
