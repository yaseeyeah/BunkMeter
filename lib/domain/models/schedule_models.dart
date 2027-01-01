import 'enums.dart';

/// Calendar date without time-of-day, stored in normalized local UTC midnight.
class LocalDate implements Comparable<LocalDate> {
  LocalDate(int year, int month, int day)
      : _dt = DateTime.utc(year, month, day);

  factory LocalDate.fromDateTime(DateTime dt) =>
      LocalDate(dt.year, dt.month, dt.day);

  factory LocalDate.parse(String iso) {
    final trimmed = iso.trim();
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(trimmed);
    if (match == null) {
      throw FormatException('Invalid ISO date "$iso", expected YYYY-MM-DD');
    }
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final dt = DateTime.utc(year, month, day);
    if (dt.year != year || dt.month != month || dt.day != day) {
      throw FormatException('Calendar date out of range: "$iso"');
    }
    return LocalDate(year, month, day);
  }

  static LocalDate? tryParse(String iso) {
    try {
      return LocalDate.parse(iso);
    } on FormatException {
      return null;
    }
  }

  final DateTime _dt;

  int get year => _dt.year;
  int get month => _dt.month;
  int get day => _dt.day;

  /// ISO weekday: 1 = Monday .. 7 = Sunday.
  int get weekday => _dt.weekday;

  DateTime toDateTime() => DateTime(year, month, day);

  LocalDate addDays(int days) {
    final next = _dt.add(Duration(days: days));
    return LocalDate(next.year, next.month, next.day);
  }

  String toIso() =>
      '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';

  bool isBefore(LocalDate other) => _dt.isBefore(other._dt);
  bool isAfter(LocalDate other) => _dt.isAfter(other._dt);

  @override
  int compareTo(LocalDate other) => _dt.compareTo(other._dt);

  @override
  bool operator ==(Object other) =>
      other is LocalDate &&
      year == other.year &&
      month == other.month &&
      day == other.day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => toIso();
}

/// Pure-Dart representation of a semester configuration.
class SemesterConfig {
  const SemesterConfig({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.defaultMinBps,
    required this.workingDaysMask,
  });

  final int id;
  final String name;
  final LocalDate startDate;
  final LocalDate endDate;
  final int defaultMinBps;

  /// Bitmask where bit `(weekday - 1)` is set for working days (Mon=1 .. Sun=7).
  final int workingDaysMask;

  bool isWorkingWeekday(int weekday) {
    if (weekday < 1 || weekday > 7) return false;
    return (workingDaysMask & (1 << (weekday - 1))) != 0;
  }

  static int maskFromWeekdays(Iterable<int> weekdays) {
    var mask = 0;
    for (final day in weekdays) {
      if (day >= 1 && day <= 7) {
        mask |= 1 << (day - 1);
      }
    }
    return mask;
  }

  static const int monToFriMask = 0x1F; // bits 0..4
  static const int monToSatMask = 0x3F; // bits 0..5
}

/// Pure-Dart subject configuration.
class SubjectConfig {
  const SubjectConfig({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    this.faculty = '',
    this.minBpsOverride,
    this.sessionUnits = 1,
    this.priorAttendedHalfUnits = 0,
    this.priorHeldHalfUnits = 0,
    this.credits = 3.0,
  });

  final int id;
  final String code;
  final String name;
  final SubjectType type;
  final String faculty;
  final int? minBpsOverride;
  final int sessionUnits;
  final int priorAttendedHalfUnits;
  final int priorHeldHalfUnits;
  final double credits;

  int effectiveMinBps(int semesterDefaultMinBps) =>
      minBpsOverride ?? semesterDefaultMinBps;
}

/// Pure-Dart recurring weekly timetable slot.
class TimetableSlotConfig {
  const TimetableSlotConfig({
    required this.id,
    required this.subjectId,
    required this.dayOfWeek,
    required this.startMinutes,
    required this.endMinutes,
    this.room = '',
    this.isActive = true,
  });

  final int id;
  final int subjectId;
  final int dayOfWeek;
  final int startMinutes;
  final int endMinutes;
  final String room;
  final bool isActive;
}

/// Persisted session record (marked, extra, substituted, or rescheduled).
class SessionRecord {
  const SessionRecord({
    this.id,
    required this.date,
    this.timetableSlotId,
    required this.subjectId,
    this.originalSubjectId,
    required this.startMinutes,
    required this.endMinutes,
    this.room = '',
    this.unitsOverride,
    this.sessionKind = SessionKind.regular,
    this.rescheduledFromDate,
    this.rescheduledFromSlotId,
    this.status = AttendanceStatus.pending,
    this.note,
    this.leaveLogId,
  });

  final int? id;
  final LocalDate date;
  final int? timetableSlotId;
  final int subjectId;
  final int? originalSubjectId;
  final int startMinutes;
  final int endMinutes;
  final String room;
  final int? unitsOverride;
  final SessionKind sessionKind;
  final LocalDate? rescheduledFromDate;
  final int? rescheduledFromSlotId;
  final AttendanceStatus status;
  final String? note;
  final int? leaveLogId;
}

/// Concrete class instance on a calendar date after merging slots, holidays, and overrides.
class ResolvedSession {
  const ResolvedSession({
    this.sessionId,
    required this.date,
    this.timetableSlotId,
    required this.subjectId,
    this.originalSubjectId,
    required this.startMinutes,
    required this.endMinutes,
    required this.room,
    required this.sessionUnits,
    required this.sessionKind,
    required this.status,
    required this.isHoliday,
    this.holidayLabel,
    this.note,
    this.leaveLogId,
  });

  final int? sessionId;
  final LocalDate date;
  final int? timetableSlotId;
  final int subjectId;
  final int? originalSubjectId;
  final int startMinutes;
  final int endMinutes;
  final String room;
  final int sessionUnits;
  final SessionKind sessionKind;
  final AttendanceStatus status;
  final bool isHoliday;
  final String? holidayLabel;
  final String? note;
  final int? leaveLogId;

  String get timeLabel =>
      '${_fmt(startMinutes)}-${_fmt(endMinutes)}';

  static String _fmt(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }
}
