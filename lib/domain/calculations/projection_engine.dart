import '../models/attendance_policy.dart';
import '../models/enums.dart';
import '../models/schedule_models.dart';
import 'headroom_calculator.dart';
import 'schedule_resolver.dart';

/// Complete attendance summary and semester projection for a subject.
class SubjectAttendanceSummary {
  const SubjectAttendanceSummary({
    required this.subject,
    required this.headroom,
    required this.remainingScheduledHalfUnits,
    required this.remainingScheduledSessions,
    required this.bestPossiblePercent,
    required this.worstPossiblePercent,
    required this.isTargetReachable,
  });

  final SubjectConfig subject;
  final HeadroomResult headroom;
  final int remainingScheduledHalfUnits;
  final int remainingScheduledSessions;
  final double bestPossiblePercent;
  final double worstPossiblePercent;
  final bool isTargetReachable;
}

/// Before/after impact on a subject when simulating leave over a date range.
class SubjectLeaveImpact {
  const SubjectLeaveImpact({
    required this.subject,
    required this.before,
    required this.after,
    required this.affectedSessions,
    required this.affectedHalfUnits,
  });

  final SubjectConfig subject;
  final HeadroomResult before;
  final HeadroomResult after;
  final int affectedSessions;
  final int affectedHalfUnits;

  double get percentDelta => after.percentage - before.percentage;
}

/// Computes subject totals, semester projections, and leave simulations.
class ProjectionEngine {
  const ProjectionEngine._();

  /// Computes current attendance and remaining-semester projections as of [asOfDate].
  static List<SubjectAttendanceSummary> summarizeSemester({
    required SemesterConfig semester,
    required List<SubjectConfig> subjects,
    required List<TimetableSlotConfig> slots,
    required Map<LocalDate, String> holidaysByDate,
    required List<SessionRecord> persistedSessions,
    required AttendancePolicy policy,
    required LocalDate asOfDate,
  }) {
    final subjectsById = {for (final s in subjects) s.id: s};

    final attendedHalfBySubject = <int, int>{
      for (final s in subjects) s.id: s.priorAttendedHalfUnits,
    };
    final heldHalfBySubject = <int, int>{
      for (final s in subjects) s.id: s.priorHeldHalfUnits,
    };

    // Accumulate all marked sessions (regardless of date, so past & today marks count).
    for (final rec in persistedSessions) {
      final subj = subjectsById[rec.subjectId];
      if (subj == null) continue;
      final units = rec.unitsOverride ?? subj.sessionUnits;
      final contrib = policy.evaluate(rec.status, units);
      attendedHalfBySubject[subj.id] =
          (attendedHalfBySubject[subj.id] ?? 0) + contrib.attendedHalfUnits;
      heldHalfBySubject[subj.id] =
          (heldHalfBySubject[subj.id] ?? 0) + contrib.heldHalfUnits;
    }

    // Count unmarked upcoming classes from asOfDate through semester.endDate.
    final remainingHalfBySubject = <int, int>{for (final s in subjects) s.id: 0};
    final remainingCountBySubject = <int, int>{for (final s in subjects) s.id: 0};

    final scanStart =
        asOfDate.isBefore(semester.startDate) ? semester.startDate : asOfDate;

    if (!scanStart.isAfter(semester.endDate)) {
      var cursor = scanStart;
      while (!cursor.isAfter(semester.endDate)) {
        final daySessions = ScheduleResolver.resolveDay(
          date: cursor,
          semester: semester,
          subjectsById: subjectsById,
          slots: slots,
          holidaysByDate: holidaysByDate,
          persistedSessions: persistedSessions,
        );
        for (final s in daySessions) {
          if (s.status == AttendanceStatus.pending && !s.isHoliday) {
            remainingHalfBySubject[s.subjectId] =
                (remainingHalfBySubject[s.subjectId] ?? 0) +
                    s.sessionUnits * 2;
            remainingCountBySubject[s.subjectId] =
                (remainingCountBySubject[s.subjectId] ?? 0) + 1;
          }
        }
        cursor = cursor.addDays(1);
      }
    }

    final summaries = <SubjectAttendanceSummary>[];
    for (final subj in subjects) {
      final attended = attendedHalfBySubject[subj.id] ?? 0;
      final held = heldHalfBySubject[subj.id] ?? 0;
      final remHalf = remainingHalfBySubject[subj.id] ?? 0;
      final remCount = remainingCountBySubject[subj.id] ?? 0;
      final minBps = subj.effectiveMinBps(semester.defaultMinBps);

      final bestAttended = attended + remHalf;
      final bestHeld = held + remHalf;
      final worstAttended = attended;
      final worstHeld = held + remHalf;

      final bestPercent =
          bestHeld == 0 ? 0.0 : (bestAttended * 100.0) / bestHeld;
      final worstPercent =
          worstHeld == 0 ? 0.0 : (worstAttended * 100.0) / worstHeld;

      final reachable = bestHeld == 0
          ? true
          : HeadroomCalculator.meetsMinimum(
              attendedHalfUnits: bestAttended,
              heldHalfUnits: bestHeld,
              minBps: minBps,
            );

      final headroom = HeadroomCalculator.calculate(
        attendedHalfUnits: attended,
        heldHalfUnits: held,
        minBps: minBps,
        sessionUnits: subj.sessionUnits,
        bestPossibleReachable: reachable,
      );

      summaries.add(
        SubjectAttendanceSummary(
          subject: subj,
          headroom: headroom,
          remainingScheduledHalfUnits: remHalf,
          remainingScheduledSessions: remCount,
          bestPossiblePercent: bestPercent,
          worstPossiblePercent: worstPercent,
          isTargetReachable: reachable,
        ),
      );
    }

    return summaries;
  }

  /// Simulates taking leave from [fromDate] through [toDate] inclusive.
  static List<SubjectLeaveImpact> simulateLeave({
    required SemesterConfig semester,
    required List<SubjectConfig> subjects,
    required List<TimetableSlotConfig> slots,
    required Map<LocalDate, String> holidaysByDate,
    required List<SessionRecord> persistedSessions,
    required AttendancePolicy policy,
    required LocalDate asOfDate,
    required LocalDate fromDate,
    required LocalDate toDate,
    SimulationLeaveMode mode = SimulationLeaveMode.absent,
  }) {
    final currentSummaries = summarizeSemester(
      semester: semester,
      subjects: subjects,
      slots: slots,
      holidaysByDate: holidaysByDate,
      persistedSessions: persistedSessions,
      policy: policy,
      asOfDate: asOfDate,
    );

    if (fromDate.isAfter(toDate)) {
      return [
        for (final s in currentSummaries)
          SubjectLeaveImpact(
            subject: s.subject,
            before: s.headroom,
            after: s.headroom,
            affectedSessions: 0,
            affectedHalfUnits: 0,
          ),
      ];
    }

    final subjectsById = {for (final s in subjects) s.id: s};
    final missedHalfBySubject = <int, int>{for (final s in subjects) s.id: 0};
    final missedSessionsBySubject = <int, int>{
      for (final s in subjects) s.id: 0,
    };

    var cursor = fromDate;
    while (!cursor.isAfter(toDate)) {
      final daySessions = ScheduleResolver.resolveDay(
        date: cursor,
        semester: semester,
        subjectsById: subjectsById,
        slots: slots,
        holidaysByDate: holidaysByDate,
        persistedSessions: persistedSessions,
      );
      for (final s in daySessions) {
        if (s.status == AttendanceStatus.pending && !s.isHoliday) {
          missedHalfBySubject[s.subjectId] =
              (missedHalfBySubject[s.subjectId] ?? 0) + s.sessionUnits * 2;
          missedSessionsBySubject[s.subjectId] =
              (missedSessionsBySubject[s.subjectId] ?? 0) + 1;
        }
      }
      cursor = cursor.addDays(1);
    }

    return [
      for (final summary in currentSummaries)
        () {
          final subj = summary.subject;
          final missedHalf = missedHalfBySubject[subj.id] ?? 0;
          final missedCount = missedSessionsBySubject[subj.id] ?? 0;
          final minBps = subj.effectiveMinBps(semester.defaultMinBps);

          final newAttended = summary.headroom.attendedHalfUnits;
          final newHeld = switch (mode) {
            SimulationLeaveMode.absent =>
              summary.headroom.heldHalfUnits + missedHalf,
            SimulationLeaveMode.excused => summary.headroom.heldHalfUnits,
          };

          final remainingAfterLeave =
              (summary.remainingScheduledHalfUnits - missedHalf)
                  .clamp(0, 1 << 30);
          final bestAfterAttended = newAttended + remainingAfterLeave;
          final bestAfterHeld = newHeld + remainingAfterLeave;
          final reachableAfter = bestAfterHeld == 0
              ? true
              : HeadroomCalculator.meetsMinimum(
                  attendedHalfUnits: bestAfterAttended,
                  heldHalfUnits: bestAfterHeld,
                  minBps: minBps,
                );

          final afterHeadroom = HeadroomCalculator.calculate(
            attendedHalfUnits: newAttended,
            heldHalfUnits: newHeld,
            minBps: minBps,
            sessionUnits: subj.sessionUnits,
            bestPossibleReachable: reachableAfter,
          );

          return SubjectLeaveImpact(
            subject: subj,
            before: summary.headroom,
            after: afterHeadroom,
            affectedSessions: missedCount,
            affectedHalfUnits: missedHalf,
          );
        }(),
    ];
  }
}
