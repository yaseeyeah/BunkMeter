import 'enums.dart';

/// Exact integer contribution of a single session in half-units (1 unit = 2 half-units).
class SessionContribution {
  const SessionContribution({
    required this.attendedHalfUnits,
    required this.heldHalfUnits,
  });

  static const zero = SessionContribution(
    attendedHalfUnits: 0,
    heldHalfUnits: 0,
  );

  final int attendedHalfUnits;
  final int heldHalfUnits;
}

/// Global rules deciding how Late, Duty Leave, and Medical Leave affect totals.
class AttendancePolicy {
  const AttendancePolicy({
    this.latePolicy = LatePolicy.present,
    this.dutyLeavePolicy = ExcusedLeavePolicy.present,
    this.medicalLeavePolicy = ExcusedLeavePolicy.excused,
  });

  final LatePolicy latePolicy;
  final ExcusedLeavePolicy dutyLeavePolicy;
  final ExcusedLeavePolicy medicalLeavePolicy;

  /// Evaluates a session with [sessionUnits] (>= 1) using exact half-unit integers.
  SessionContribution evaluate(AttendanceStatus status, int sessionUnits) {
    assert(sessionUnits >= 1, 'sessionUnits must be at least 1');
    final full = sessionUnits * 2;
    final half = sessionUnits;

    switch (status) {
      case AttendanceStatus.pending:
      case AttendanceStatus.cancelled:
      case AttendanceStatus.holiday:
        return SessionContribution.zero;
      case AttendanceStatus.present:
        return SessionContribution(
          attendedHalfUnits: full,
          heldHalfUnits: full,
        );
      case AttendanceStatus.absent:
        return SessionContribution(
          attendedHalfUnits: 0,
          heldHalfUnits: full,
        );
      case AttendanceStatus.late:
        return switch (latePolicy) {
          LatePolicy.present => SessionContribution(
              attendedHalfUnits: full,
              heldHalfUnits: full,
            ),
          LatePolicy.half => SessionContribution(
              attendedHalfUnits: half,
              heldHalfUnits: full,
            ),
          LatePolicy.absent => SessionContribution(
              attendedHalfUnits: 0,
              heldHalfUnits: full,
            ),
        };
      case AttendanceStatus.dutyLeave:
        return _evaluateExcusedPolicy(dutyLeavePolicy, full);
      case AttendanceStatus.medicalLeave:
        return _evaluateExcusedPolicy(medicalLeavePolicy, full);
    }
  }

  SessionContribution _evaluateExcusedPolicy(
    ExcusedLeavePolicy policy,
    int fullHalfUnits,
  ) {
    return switch (policy) {
      ExcusedLeavePolicy.present => SessionContribution(
          attendedHalfUnits: fullHalfUnits,
          heldHalfUnits: fullHalfUnits,
        ),
      ExcusedLeavePolicy.excused => SessionContribution.zero,
      ExcusedLeavePolicy.absent => SessionContribution(
          attendedHalfUnits: 0,
          heldHalfUnits: fullHalfUnits,
        ),
    };
  }
}
