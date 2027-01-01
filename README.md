# Bunkmeter — Offline Student Attendance Tracker (Android)

An offline-first Material 3 Android app built with Flutter, Riverpod, Drift (SQLite), `flutter_local_notifications`, and `home_widget` that helps college students track attendance, know exactly how much leave they can safely take, and never miss a class.

No login, no backend server — all data stays on the device.

---

## Key Features

### 1. First-Run Setup & Timetable Import (Markdown + Manual)
- Configure semester name, start/end dates, global minimum attendance % (default `75%`), working days, and declared holidays.
- **Mid-semester joiner support**: enter past attended and held class counts per subject.
- **Markdown Timetable Importer**: pick a `.md` file or paste text, inspect a live preview, see **1-based line-numbered error & warning diagnostics**, copy the canonical sample template, or export your timetable back to Markdown.
- **Manual Editor**: add/edit/delete subjects (including hours/units per session, e.g., `2` for labs, custom minimum %, color, credits) and weekly timetable slots.

### 2. Exact Integer Headroom Calculator
For attended half-units $A$, held half-units $T$, and minimum fraction $r = p / q$ (in basis points):
- **Safe ($A \cdot q \ge p \cdot T$)**: skippable classes computed via exact integer division (`floor((A*q - p*T) / p)`) without floating-point boundary drift.
- **Below minimum ($A \cdot q < p \cdot T$)**: required streak computed via integer ceiling division (`ceil((p*T - A*q) / (q - p))`).
- Handles $T = 0$ and $r = 100\%$ without crashing or dividing by zero.
- **Semester Projection**: best and worst possible final percentages across remaining non-holiday classes, with an **Unreachable** warning if the minimum can no longer be reached.
- **Leave Simulator**: *"What if I take leave from date X to Y?"* showing before/after percentages and headroom for every subject.

### 3. Attendance Marking & Schedule Adjustments
- **7 statuses**: `Present`, `Absent`, `Late`, `Duty Leave`, `Medical Leave`, `Cancelled`, `Holiday`.
- `Cancelled` and `Holiday` count in neither attended nor held.
- Configurable counting policies for `Late` (Present / Half 50% / Absent), `Duty Leave`, and `Medical Leave`.
- Mark from the **Today** screen, **Calendar** (past-date editing), **Notification action buttons**, or the **Android Home Screen Widget**.
- Supports **Mark whole day**, **Undo**, **Extra classes**, **Substitutions**, **Rescheduled classes**, and **per-session notes**.

### 4. Smart Alerts, Permissions & Home Screen Widget
- Before-class reminders (default 10 min) including room & current headroom.
- Post-class *"Did you attend?"* prompt with direct `Present` / `Absent` / `Cancelled` notification action buttons.
- Dedicated high-importance **Critical Attendance Alerts** channel when a subject falls below minimum, plus **1 skip left** warnings.
- Evening summary of tomorrow's classes; holiday suppression; `BOOT_COMPLETED` alarm rescheduling; Android notification, exact-alarm, and battery optimization diagnostics.
- Interactive Android Home Screen Widget (`AttendanceWidgetProvider`) showing next class & headroom with quick `Present` / `Absent` marking.

### 5. Student Planner, Reports & Backup
- **Deadlines**: Assignments, lab records, and exams with scheduled reminders.
- **Leave Log**: Record duty/medical/personal leaves with attached document photos stored locally.
- **Internal Marks Tracker**: Per-subject assessment breakdown with weighted percentage.
- **SGPA / CGPA Calculator**: Credit-weighted SGPA + cumulative CGPA with an editable grade scale.
- **Reports & Backup**: Export **PDF** and **CSV** attendance reports; create & restore portable `.zip` backups (SQLite tables + attached photos).

---

## Architecture

```text
lib/
├── domain/                  # Pure Dart (no Flutter imports)
│   ├── models/              # Enums, AttendancePolicy, LocalDate, configs
│   ├── calculations/        # HeadroomCalculator, ScheduleResolver, ProjectionEngine, GradesCalculator
│   └── parsers/             # MarkdownTimetableParser (line-numbered errors, serializer, template)
├── data/
│   ├── db/                  # Drift SQLite tables & AppDatabase
│   ├── repositories/        # AttendanceRepository
│   └── services/            # NotificationService, HomeWidgetService, ExportBackupService
├── application/             # Riverpod providers & reactive streams
└── presentation/            # Material 3 light/dark UI (Today, Subjects, Detail + Chart, Calendar, Planner, Settings)
```

---

## Markdown Format Example

```markdown
# Semester: S4
Start: 2027-01-04
End: 2027-05-15
Minimum: 75

## Subjects
| Code | Name | Type | Faculty | Minimum |
|------|------|------|---------|---------|
| MA201 | Mathematics | Theory | Dr. A | 75 |
| CS202L | Programming Lab | Lab | Ms. B | 80 |

## Monday
| Time | Code | Room |
|------|------|------|
| 09:00-10:00 | MA201 | R12 |
| 14:00-16:00 | CS202L | Lab 1 |
```

---

## Build & Test

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter build apk --release
```

Release APK output path: `build/app/outputs/flutter-apk/app-release.apk`.
