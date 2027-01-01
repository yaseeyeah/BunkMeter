import '../models/enums.dart';
import '../models/schedule_models.dart';

/// Resolves concrete sessions for a date or date range from timetable slots,
/// holidays, and persisted session overrides/marks.
class ScheduleResolver {
  const ScheduleResolver._();

  /// Resolves all classes for [date] sorted chronologically by [startMinutes].
  static List<ResolvedSession> resolveDay({
    required LocalDate date,
    required SemesterConfig semester,
    required Map<int, SubjectConfig> subjectsById,
    required List<TimetableSlotConfig> slots,
    required Map<LocalDate, String> holidaysByDate,
    required List<SessionRecord> persistedSessions,
  }) {
    if (date.isBefore(semester.startDate) || date.isAfter(semester.endDate)) {
      // Still surface any explicitly persisted extra/rescheduled classes on that date.
      return _persistedOnly(date, subjectsById, persistedSessions, holidaysByDate);
    }

    final holidayLabel = holidaysByDate[date];
    final isHoliday = holidayLabel != null;

    // Identify slots rescheduled *away* from this date so they aren't duplicated.
    final movedAwaySlotIds = <int>{};
    for (final s in persistedSessions) {
      if (s.sessionKind == SessionKind.rescheduled &&
          s.rescheduledFromDate == date &&
          s.rescheduledFromSlotId != null) {
        movedAwaySlotIds.add(s.rescheduledFromSlotId!);
      }
    }

    final dayRecords =
        persistedSessions.where((s) => s.date == date).toList(growable: false);

    final recordBySlotId = <int, SessionRecord>{};
    final nonSlotRecords = <SessionRecord>[];

    for (final rec in dayRecords) {
      if (rec.timetableSlotId != null &&
          rec.sessionKind != SessionKind.rescheduled) {
        recordBySlotId[rec.timetableSlotId!] = rec;
      } else {
        nonSlotRecords.add(rec);
      }
    }

    final resolved = <ResolvedSession>[];

    // Add regular timetable slots for this weekday if it's a working day.
    if (semester.isWorkingWeekday(date.weekday)) {
      for (final slot in slots) {
        if (!slot.isActive || slot.dayOfWeek != date.weekday) continue;
        if (movedAwaySlotIds.contains(slot.id)) continue;

        final override = recordBySlotId[slot.id];
        if (override != null) {
          final subj = subjectsById[override.subjectId];
          final units = override.unitsOverride ?? subj?.sessionUnits ?? 1;
          resolved.add(
            ResolvedSession(
              sessionId: override.id,
              date: date,
              timetableSlotId: slot.id,
              subjectId: override.subjectId,
              originalSubjectId: override.originalSubjectId,
              startMinutes: override.startMinutes,
              endMinutes: override.endMinutes,
              room: override.room,
              sessionUnits: units,
              sessionKind: override.sessionKind,
              status: isHoliday && !override.status.isMarked
                  ? AttendanceStatus.holiday
                  : override.status,
              isHoliday: isHoliday,
              holidayLabel: holidayLabel,
              note: override.note,
              leaveLogId: override.leaveLogId,
            ),
          );
        } else if (!isHoliday) {
          final subj = subjectsById[slot.subjectId];
          resolved.add(
            ResolvedSession(
              sessionId: null,
              date: date,
              timetableSlotId: slot.id,
              subjectId: slot.subjectId,
              originalSubjectId: null,
              startMinutes: slot.startMinutes,
              endMinutes: slot.endMinutes,
              room: slot.room,
              sessionUnits: subj?.sessionUnits ?? 1,
              sessionKind: SessionKind.regular,
              status: AttendanceStatus.pending,
              isHoliday: false,
              holidayLabel: null,
            ),
          );
        }
      }
    }

    // Add extra and rescheduled-in sessions targeting this date.
    for (final rec in nonSlotRecords) {
      final subj = subjectsById[rec.subjectId];
      resolved.add(
        ResolvedSession(
          sessionId: rec.id,
          date: date,
          timetableSlotId: rec.timetableSlotId,
          subjectId: rec.subjectId,
          originalSubjectId: rec.originalSubjectId,
          startMinutes: rec.startMinutes,
          endMinutes: rec.endMinutes,
          room: rec.room,
          sessionUnits: rec.unitsOverride ?? subj?.sessionUnits ?? 1,
          sessionKind: rec.sessionKind,
          status: rec.status,
          isHoliday: isHoliday,
          holidayLabel: holidayLabel,
          note: rec.note,
          leaveLogId: rec.leaveLogId,
        ),
      );
    }

    resolved.sort((a, b) {
      final cmp = a.startMinutes.compareTo(b.startMinutes);
      if (cmp != 0) return cmp;
      return a.endMinutes.compareTo(b.endMinutes);
    });

    return resolved;
  }

  static List<ResolvedSession> _persistedOnly(
    LocalDate date,
    Map<int, SubjectConfig> subjectsById,
    List<SessionRecord> persistedSessions,
    Map<LocalDate, String> holidaysByDate,
  ) {
    final holidayLabel = holidaysByDate[date];
    final resolved = <ResolvedSession>[];
    for (final rec in persistedSessions) {
      if (rec.date != date) continue;
      final subj = subjectsById[rec.subjectId];
      resolved.add(
        ResolvedSession(
          sessionId: rec.id,
          date: date,
          timetableSlotId: rec.timetableSlotId,
          subjectId: rec.subjectId,
          originalSubjectId: rec.originalSubjectId,
          startMinutes: rec.startMinutes,
          endMinutes: rec.endMinutes,
          room: rec.room,
          sessionUnits: rec.unitsOverride ?? subj?.sessionUnits ?? 1,
          sessionKind: rec.sessionKind,
          status: rec.status,
          isHoliday: holidayLabel != null,
          holidayLabel: holidayLabel,
          note: rec.note,
          leaveLogId: rec.leaveLogId,
        ),
      );
    }
    resolved.sort((a, b) => a.startMinutes.compareTo(b.startMinutes));
    return resolved;
  }
}
