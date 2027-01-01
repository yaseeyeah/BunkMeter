/// Classification of a college course/subject.
enum SubjectType {
  theory('Theory'),
  lab('Lab'),
  tutorial('Tutorial'),
  other('Other');

  const SubjectType(this.label);
  final String label;

  static SubjectType fromString(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in values) {
      if (value.name.toLowerCase() == normalized ||
          value.label.toLowerCase() == normalized) {
        return value;
      }
    }
    return SubjectType.other;
  }
}

/// Attendance status of an individual class session.
enum AttendanceStatus {
  pending('Pending'),
  present('Present'),
  absent('Absent'),
  late('Late'),
  dutyLeave('Duty Leave'),
  medicalLeave('Medical Leave'),
  cancelled('Cancelled'),
  holiday('Holiday');

  const AttendanceStatus(this.label);
  final String label;

  bool get isMarked => this != AttendanceStatus.pending;

  bool get isNonHeldByDefinition =>
      this == AttendanceStatus.cancelled ||
      this == AttendanceStatus.holiday ||
      this == AttendanceStatus.pending;
}

/// Origin/modification type of a class session on a specific date.
enum SessionKind {
  regular('Regular'),
  extra('Extra'),
  substituted('Substituted'),
  rescheduled('Rescheduled');

  const SessionKind(this.label);
  final String label;
}

/// How a "Late" mark counts toward attendance.
enum LatePolicy {
  present('Count as Present (100%)'),
  half('Count as Half (50%)'),
  absent('Count as Absent (0%)');

  const LatePolicy(this.label);
  final String label;
}

/// How "Duty Leave" or "Medical Leave" counts toward attendance.
enum ExcusedLeavePolicy {
  present('Count as Present'),
  excused('Excused (not in held or attended)'),
  absent('Count as Absent');

  const ExcusedLeavePolicy(this.label);
  final String label;
}

/// Overall health category for a subject's attendance.
enum HeadroomHealth {
  noClasses('No data'),
  safe('Safe'),
  warning('Low headroom'),
  belowMinimum('Below min'),
  unreachable('Unreachable');

  const HeadroomHealth(this.label);
  final String label;
}

/// Category of planner deadline items.
enum PlannerItemKind {
  assignment('Assignment'),
  labRecord('Lab Record'),
  exam('Exam');

  const PlannerItemKind(this.label);
  final String label;
}

/// Type of leave entry in the leave log.
enum LeaveType {
  duty('Duty Leave'),
  medical('Medical Leave'),
  personal('Personal');

  const LeaveType(this.label);
  final String label;
}

/// How a simulated leave window treats missed sessions.
enum SimulationLeaveMode {
  absent('Count as Absent'),
  excused('Excused (Duty / Medical excluded)');

  const SimulationLeaveMode(this.label);
  final String label;
}
