import 'package:attend_flow/domain/calculations/headroom_calculator.dart';
import 'package:attend_flow/domain/calculations/projection_engine.dart';
import 'package:attend_flow/domain/calculations/schedule_resolver.dart';
import 'package:attend_flow/domain/models/attendance_policy.dart';
import 'package:attend_flow/domain/models/enums.dart';
import 'package:attend_flow/domain/models/schedule_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HeadroomCalculator', () {
    test('handles T = 0 gracefully without crashing', () {
      final res = HeadroomCalculator.calculate(
        attendedHalfUnits: 0,
        heldHalfUnits: 0,
        minBps: 7500,
      );
      expect(res.percentage, 0.0);
      expect(res.canSkipSessions, 0);
      expect(res.mustAttendSessions, 0);
      expect(res.health, HeadroomHealth.noClasses);
      expect(res.summaryText, 'No classes held yet');
    });

    test('handles r = 100% when all attended vs after a miss', () {
      final perfect = HeadroomCalculator.calculate(
        attendedHalfUnits: 10,
        heldHalfUnits: 10,
        minBps: 10000,
      );
      expect(perfect.isAtOrAboveMin, isTrue);
      expect(perfect.canSkipSessions, 0);
      expect(perfect.isTargetUnreachable, isFalse);

      final missedOne = HeadroomCalculator.calculate(
        attendedHalfUnits: 8,
        heldHalfUnits: 10,
        minBps: 10000,
      );
      expect(missedOne.isAtOrAboveMin, isFalse);
      expect(missedOne.isTargetUnreachable, isTrue);
      expect(missedOne.health, HeadroomHealth.unreachable);
      expect(missedOne.summaryText, '100% can no longer be reached');
    });

    test('handles r = 0% without crashing', () {
      final res = HeadroomCalculator.calculate(
        attendedHalfUnits: 0,
        heldHalfUnits: 10,
        minBps: 0,
      );
      expect(res.isAtOrAboveMin, isTrue);
      expect(res.health, HeadroomHealth.safe);
    });

    test('avoids floating-point rounding drift at exact thresholds', () {
      // 70% threshold: 21/30 = 70.00% exactly -> skip 0, at limit.
      final exact70 = HeadroomCalculator.calculate(
        attendedHalfUnits: 42,
        heldHalfUnits: 60,
        minBps: 7000,
      );
      expect(exact70.isAtOrAboveMin, isTrue);
      expect(exact70.canSkipSessions, 0);

      // 70% threshold: 21/25 = 84% -> floor(21 / 0.7 - 25) = 5 exactly!
      // Floating point 21 / 0.7 can evaluate to 29.999999999999996 -> 4!
      final fiveSkips70 = HeadroomCalculator.calculate(
        attendedHalfUnits: 42,
        heldHalfUnits: 50,
        minBps: 7000,
      );
      expect(fiveSkips70.isAtOrAboveMin, isTrue);
      expect(fiveSkips70.canSkipSessions, 5);
      expect(fiveSkips70.summaryText, 'You can skip 5 more');

      // 75% threshold: 6/8 = 75% -> 0 skips; 8/8 -> 2 skips; 9/12 -> 0 skips.
      final exact75 = HeadroomCalculator.calculate(
        attendedHalfUnits: 12,
        heldHalfUnits: 16,
        minBps: 7500,
      );
      expect(exact75.isAtOrAboveMin, isTrue);
      expect(exact75.canSkipSessions, 0);

      // 75% threshold: 2/4 = 50% -> attend next 4 -> 6/8 = 75%.
      final below75 = HeadroomCalculator.calculate(
        attendedHalfUnits: 4,
        heldHalfUnits: 8,
        minBps: 7500,
      );
      expect(below75.isAtOrAboveMin, isFalse);
      expect(below75.mustAttendSessions, 4);
      expect(below75.summaryText, 'Attend the next 4');
      expect(below75.health, HeadroomHealth.belowMinimum);
    });

    test('computes session headroom accurately for 2-hour lab sessions', () {
      // 4 labs attended of 4 held (sessionUnits = 2 => 16/16 half-units), min 75%.
      // Skippable half-units = floor((16*4 - 3*16)/3) = 5 => 5 ~/ 4 = 1 lab.
      final labSafe = HeadroomCalculator.calculate(
        attendedHalfUnits: 16,
        heldHalfUnits: 16,
        minBps: 7500,
        sessionUnits: 2,
      );
      expect(labSafe.canSkipSessions, 1);
      expect(labSafe.health, HeadroomHealth.warning);
      expect(labSafe.summaryText, 'You can skip 1 more');

      // 2 labs attended of 4 held (8/16 half-units), min 75% => need 4 more labs.
      final labBehind = HeadroomCalculator.calculate(
        attendedHalfUnits: 8,
        heldHalfUnits: 16,
        minBps: 7500,
        sessionUnits: 2,
      );
      expect(labBehind.mustAttendSessions, 4);
    });

    test('handles fractional basis points like 75.5%', () {
      final res = HeadroomCalculator.calculate(
        attendedHalfUnits: 151,
        heldHalfUnits: 200,
        minBps: 7550,
      );
      expect(res.isAtOrAboveMin, isTrue);
      expect(res.canSkipSessions, 0);

      final justBelow = HeadroomCalculator.calculate(
        attendedHalfUnits: 150,
        heldHalfUnits: 200,
        minBps: 7550,
      );
      expect(justBelow.isAtOrAboveMin, isFalse);
      expect(justBelow.mustAttendSessions, greaterThan(0));
    });
  });

  group('AttendancePolicy', () {
    test('cancelled, holiday, and pending contribute zero to attended and held', () {
      const policy = AttendancePolicy();
      for (final status in [
        AttendanceStatus.cancelled,
        AttendanceStatus.holiday,
        AttendanceStatus.pending,
      ]) {
        final c = policy.evaluate(status, 2);
        expect(c.attendedHalfUnits, 0);
        expect(c.heldHalfUnits, 0);
      }
    });

    test('evaluates late=half, duty=present, medical=excused cleanly', () {
      const policy = AttendancePolicy(
        latePolicy: LatePolicy.half,
        dutyLeavePolicy: ExcusedLeavePolicy.present,
        medicalLeavePolicy: ExcusedLeavePolicy.excused,
      );

      final late1 = policy.evaluate(AttendanceStatus.late, 1);
      expect(late1.attendedHalfUnits, 1);
      expect(late1.heldHalfUnits, 2);

      final lateLab = policy.evaluate(AttendanceStatus.late, 2);
      expect(lateLab.attendedHalfUnits, 2);
      expect(lateLab.heldHalfUnits, 4);

      final duty = policy.evaluate(AttendanceStatus.dutyLeave, 1);
      expect(duty.attendedHalfUnits, 2);
      expect(duty.heldHalfUnits, 2);

      final medical = policy.evaluate(AttendanceStatus.medicalLeave, 1);
      expect(medical.attendedHalfUnits, 0);
      expect(medical.heldHalfUnits, 0);
    });
  });

  group('ScheduleResolver & ProjectionEngine', () {
    final semester = SemesterConfig(
      id: 1,
      name: 'S4',
      startDate: LocalDate(2027, 1, 4), // Monday
      endDate: LocalDate(2027, 1, 15), // Friday (2 weeks = 10 weekdays)
      defaultMinBps: 7500,
      workingDaysMask: SemesterConfig.monToFriMask,
    );

    const math = SubjectConfig(
      id: 1,
      code: 'MA201',
      name: 'Mathematics',
      type: SubjectType.theory,
      sessionUnits: 1,
      priorAttendedHalfUnits: 2, // 1 prior present
      priorHeldHalfUnits: 4, // out of 2 prior held (50%)
    );

    const lab = SubjectConfig(
      id: 2,
      code: 'CS202L',
      name: 'Programming Lab',
      type: SubjectType.lab,
      minBpsOverride: 8000,
      sessionUnits: 2,
    );

    final slots = [
      const TimetableSlotConfig(
        id: 10,
        subjectId: 1,
        dayOfWeek: DateTime.monday,
        startMinutes: 540,
        endMinutes: 600,
        room: 'R12',
      ),
      const TimetableSlotConfig(
        id: 11,
        subjectId: 1,
        dayOfWeek: DateTime.wednesday,
        startMinutes: 540,
        endMinutes: 600,
        room: 'R12',
      ),
      const TimetableSlotConfig(
        id: 12,
        subjectId: 2,
        dayOfWeek: DateTime.monday,
        startMinutes: 840,
        endMinutes: 960,
        room: 'Lab 1',
      ),
    ];

    test('resolves holidays, substitutions, reschedules, and extra classes', () {
      final holidays = {LocalDate(2027, 1, 6): 'Midweek Break'}; // Wed
      final persisted = [
        // Substitute Monday math with lab? Let's say substitute Mon math on Jan 4.
        SessionRecord(
          id: 1,
          date: LocalDate(2027, 1, 4),
          timetableSlotId: 10,
          subjectId: 2,
          originalSubjectId: 1,
          startMinutes: 540,
          endMinutes: 600,
          room: 'R12',
          sessionKind: SessionKind.substituted,
          status: AttendanceStatus.present,
        ),
        // Reschedule Mon Jan 11 lab to Tue Jan 12.
        SessionRecord(
          id: 2,
          date: LocalDate(2027, 1, 12),
          timetableSlotId: 12,
          subjectId: 2,
          startMinutes: 600,
          endMinutes: 720,
          room: 'Lab 2',
          sessionKind: SessionKind.rescheduled,
          rescheduledFromDate: LocalDate(2027, 1, 11),
          rescheduledFromSlotId: 12,
          status: AttendanceStatus.pending,
        ),
        // Extra math class on Saturday Jan 9.
        SessionRecord(
          id: 3,
          date: LocalDate(2027, 1, 9),
          subjectId: 1,
          startMinutes: 600,
          endMinutes: 660,
          room: 'R15',
          sessionKind: SessionKind.extra,
          status: AttendanceStatus.present,
        ),
      ];

      // Holiday Wed Jan 6 hides regular pending slots.
      final wed = ScheduleResolver.resolveDay(
        date: LocalDate(2027, 1, 6),
        semester: semester,
        subjectsById: {1: math, 2: lab},
        slots: slots,
        holidaysByDate: holidays,
        persistedSessions: persisted,
      );
      expect(wed, isEmpty);

      // Mon Jan 11 should only have Math (since Lab moved to Tue Jan 12).
      final mon11 = ScheduleResolver.resolveDay(
        date: LocalDate(2027, 1, 11),
        semester: semester,
        subjectsById: {1: math, 2: lab},
        slots: slots,
        holidaysByDate: holidays,
        persistedSessions: persisted,
      );
      expect(mon11.length, 1);
      expect(mon11.first.subjectId, 1);

      // Tue Jan 12 should have the rescheduled Lab.
      final tue12 = ScheduleResolver.resolveDay(
        date: LocalDate(2027, 1, 12),
        semester: semester,
        subjectsById: {1: math, 2: lab},
        slots: slots,
        holidaysByDate: holidays,
        persistedSessions: persisted,
      );
      expect(tue12.length, 1);
      expect(tue12.first.subjectId, 2);
      expect(tue12.first.room, 'Lab 2');

      // Sat Jan 9 should have the extra Math class.
      final sat9 = ScheduleResolver.resolveDay(
        date: LocalDate(2027, 1, 9),
        semester: semester,
        subjectsById: {1: math, 2: lab},
        slots: slots,
        holidaysByDate: holidays,
        persistedSessions: persisted,
      );
      expect(sat9.length, 1);
      expect(sat9.first.sessionKind, SessionKind.extra);
    });

    test('computes best/worst projection, unreachable warning, and leave sim', () {
      // Short semester: Mon Jan 4 - Fri Jan 8 (Math on Mon & Wed = 2 sessions).
      final shortSem = SemesterConfig(
        id: 1,
        name: 'S4',
        startDate: LocalDate(2027, 1, 4),
        endDate: LocalDate(2027, 1, 8),
        defaultMinBps: 7500,
        workingDaysMask: SemesterConfig.monToFriMask,
      );

      // Student already has 0/4 prior math (0%), only 1 remaining class on Wed Jan 6
      // (since Mon Jan 4 is already marked absent => 0/6). Best possible = 2/8 = 25% < 75%!
      const strugglingMath = SubjectConfig(
        id: 1,
        code: 'MA201',
        name: 'Mathematics',
        type: SubjectType.theory,
        priorAttendedHalfUnits: 0,
        priorHeldHalfUnits: 4,
      );

      final persisted = [
        SessionRecord(
          id: 1,
          date: LocalDate(2027, 1, 4),
          timetableSlotId: 10,
          subjectId: 1,
          startMinutes: 540,
          endMinutes: 600,
          status: AttendanceStatus.absent,
        ),
      ];

      final summaries = ProjectionEngine.summarizeSemester(
        semester: shortSem,
        subjects: [strugglingMath],
        slots: [slots[0], slots[1]],
        holidaysByDate: const {},
        persistedSessions: persisted,
        policy: const AttendancePolicy(),
        asOfDate: LocalDate(2027, 1, 5),
      );

      final s = summaries.first;
      expect(s.remainingScheduledSessions, 1);
      expect(s.bestPossiblePercent, closeTo(25.0, 0.01));
      expect(s.worstPossiblePercent, closeTo(0.0, 0.01));
      expect(s.isTargetReachable, isFalse);
      expect(s.headroom.health, HeadroomHealth.unreachable);

      // Leave simulation across Tue Jan 5..Thu Jan 7 (includes Wed math class).
      final sim = ProjectionEngine.simulateLeave(
        semester: shortSem,
        subjects: [strugglingMath],
        slots: [slots[0], slots[1]],
        holidaysByDate: const {},
        persistedSessions: persisted,
        policy: const AttendancePolicy(),
        asOfDate: LocalDate(2027, 1, 5),
        fromDate: LocalDate(2027, 1, 5),
        toDate: LocalDate(2027, 1, 7),
        mode: SimulationLeaveMode.absent,
      );
      expect(sim.first.affectedSessions, 1);
      expect(sim.first.after.heldHalfUnits, 8);
    });
  });
}
