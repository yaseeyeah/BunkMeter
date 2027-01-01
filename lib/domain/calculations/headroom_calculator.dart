import '../models/enums.dart';

/// Pure-Dart result of an attendance headroom calculation.
class HeadroomResult {
  const HeadroomResult({
    required this.attendedHalfUnits,
    required this.heldHalfUnits,
    required this.sessionUnits,
    required this.minBps,
    required this.percentage,
    required this.isAtOrAboveMin,
    required this.canSkipSessions,
    required this.canSkipHalfUnits,
    required this.mustAttendSessions,
    required this.mustAttendHalfUnits,
    required this.isTargetUnreachable,
    required this.health,
    required this.summaryText,
  });

  final int attendedHalfUnits;
  final int heldHalfUnits;
  final int sessionUnits;

  /// Minimum threshold in basis points (e.g. 7500 = 75.00%, 10000 = 100.00%).
  final int minBps;

  /// Current percentage in 0..100 (0.0 when [heldHalfUnits] == 0).
  final double percentage;

  final bool isAtOrAboveMin;
  final int canSkipSessions;
  final int canSkipHalfUnits;
  final int mustAttendSessions;
  final int mustAttendHalfUnits;

  /// True if the minimum can no longer be reached (either 100% after any miss,
  /// or when remaining semester classes are insufficient).
  final bool isTargetUnreachable;

  final HeadroomHealth health;
  final String summaryText;

  double get attendedDisplayUnits => attendedHalfUnits / 2.0;
  double get heldDisplayUnits => heldHalfUnits / 2.0;
  double get minPercent => minBps / 100.0;
}

/// Integer-arithmetic headroom calculator free of floating-point boundary drift.
class HeadroomCalculator {
  const HeadroomCalculator._();

  static const int bpsDenominator = 10000;

  /// Computes attendance headroom for [attendedHalfUnits] out of [heldHalfUnits].
  ///
  /// [minBps] is in `0..10000` (e.g. `7500` for 75%).
  /// [sessionUnits] is the number of hours/units one class session counts (>= 1).
  /// [bestPossibleReachable] can be supplied from semester projection to mark
  /// the target unreachable even when `minBps < 10000`.
  static HeadroomResult calculate({
    required int attendedHalfUnits,
    required int heldHalfUnits,
    required int minBps,
    int sessionUnits = 1,
    bool? bestPossibleReachable,
  }) {
    final safeAttended = attendedHalfUnits < 0 ? 0 : attendedHalfUnits;
    final safeHeld = heldHalfUnits < 0 ? 0 : heldHalfUnits;
    final safeMinBps = minBps.clamp(0, bpsDenominator);
    final safeSessionUnits = sessionUnits < 1 ? 1 : sessionUnits;
    final sessionHalfUnits = safeSessionUnits * 2;

    if (safeHeld == 0) {
      final unreachable = bestPossibleReachable == false;
      return HeadroomResult(
        attendedHalfUnits: 0,
        heldHalfUnits: 0,
        sessionUnits: safeSessionUnits,
        minBps: safeMinBps,
        percentage: 0.0,
        isAtOrAboveMin: true,
        canSkipSessions: 0,
        canSkipHalfUnits: 0,
        mustAttendSessions: 0,
        mustAttendHalfUnits: 0,
        isTargetUnreachable: unreachable,
        health: unreachable
            ? HeadroomHealth.unreachable
            : HeadroomHealth.noClasses,
        summaryText: unreachable
            ? 'Minimum ${formatPercent(safeMinBps)} cannot be reached'
            : 'No classes held yet',
      );
    }

    final percentage = (safeAttended * 100.0) / safeHeld;

    // Reduce fraction r = p / q using GCD for smaller exact integers.
    final g = _gcd(safeMinBps, bpsDenominator);
    final p = safeMinBps ~/ g;
    final q = bpsDenominator ~/ g;

    // Exact cross-multiplication: A / T >= p / q  <==>  A * q >= p * T
    final lhs = safeAttended * q;
    final rhs = p * safeHeld;
    final isAtOrAbove = lhs >= rhs;

    if (safeMinBps == 0) {
      return HeadroomResult(
        attendedHalfUnits: safeAttended,
        heldHalfUnits: safeHeld,
        sessionUnits: safeSessionUnits,
        minBps: safeMinBps,
        percentage: percentage,
        isAtOrAboveMin: true,
        canSkipSessions: 999,
        canSkipHalfUnits: 999 * sessionHalfUnits,
        mustAttendSessions: 0,
        mustAttendHalfUnits: 0,
        isTargetUnreachable: false,
        health: HeadroomHealth.safe,
        summaryText: 'No minimum required',
      );
    }

    if (isAtOrAbove) {
      // floor(A / (p/q) - T) = floor((A*q - p*T) / p)
      final skippableHalfUnits = (lhs - rhs) ~/ p;
      final skippableSessions = skippableHalfUnits ~/ sessionHalfUnits;

      final health = skippableSessions <= 1
          ? HeadroomHealth.warning
          : HeadroomHealth.safe;

      final summary = switch (skippableSessions) {
        0 => "Right at the limit — don't skip next",
        1 => 'You can skip 1 more',
        _ => 'You can skip $skippableSessions more',
      };

      return HeadroomResult(
        attendedHalfUnits: safeAttended,
        heldHalfUnits: safeHeld,
        sessionUnits: safeSessionUnits,
        minBps: safeMinBps,
        percentage: percentage,
        isAtOrAboveMin: true,
        canSkipSessions: skippableSessions,
        canSkipHalfUnits: skippableHalfUnits,
        mustAttendSessions: 0,
        mustAttendHalfUnits: 0,
        isTargetUnreachable: false,
        health: health,
        summaryText: summary,
      );
    }

    // Below minimum: A / T < p / q
    // Handle r == 100% (p == q): (1 - r) == 0, impossible to reach 100% again.
    if (p >= q) {
      return HeadroomResult(
        attendedHalfUnits: safeAttended,
        heldHalfUnits: safeHeld,
        sessionUnits: safeSessionUnits,
        minBps: safeMinBps,
        percentage: percentage,
        isAtOrAboveMin: false,
        canSkipSessions: 0,
        canSkipHalfUnits: 0,
        mustAttendSessions: 0,
        mustAttendHalfUnits: 0,
        isTargetUnreachable: true,
        health: HeadroomHealth.unreachable,
        summaryText: '100% can no longer be reached',
      );
    }

    // ceil((p/q * T - A) / (1 - p/q)) = ceil((p*T - A*q) / (q - p))
    final numerator = rhs - lhs;
    final denominator = q - p;
    final neededHalfUnits = (numerator + denominator - 1) ~/ denominator;
    final neededSessions =
        (neededHalfUnits + sessionHalfUnits - 1) ~/ sessionHalfUnits;

    final unreachable = bestPossibleReachable == false;
    final health = unreachable
        ? HeadroomHealth.unreachable
        : HeadroomHealth.belowMinimum;
    final summary = unreachable
        ? 'Minimum ${formatPercent(safeMinBps)} unreachable (need $neededSessions)'
        : 'Attend the next $neededSessions';

    return HeadroomResult(
      attendedHalfUnits: safeAttended,
      heldHalfUnits: safeHeld,
      sessionUnits: safeSessionUnits,
      minBps: safeMinBps,
      percentage: percentage,
      isAtOrAboveMin: false,
      canSkipSessions: 0,
      canSkipHalfUnits: 0,
      mustAttendSessions: neededSessions,
      mustAttendHalfUnits: neededHalfUnits,
      isTargetUnreachable: unreachable,
      health: health,
      summaryText: summary,
    );
  }

  /// Checks whether [attendedHalfUnits] / [heldHalfUnits] meets [minBps]
  /// using exact integer cross-multiplication.
  static bool meetsMinimum({
    required int attendedHalfUnits,
    required int heldHalfUnits,
    required int minBps,
  }) {
    if (heldHalfUnits <= 0) return true;
    final clamped = minBps.clamp(0, bpsDenominator);
    return attendedHalfUnits * bpsDenominator >= clamped * heldHalfUnits;
  }

  static String formatPercent(int bps) {
    if (bps % 100 == 0) {
      return '${bps ~/ 100}%';
    }
    return '${(bps / 100.0).toStringAsFixed(1)}%';
  }

  static int _gcd(int a, int b) {
    var x = a.abs();
    var y = b.abs();
    while (y != 0) {
      final t = x % y;
      x = y;
      y = t;
    }
    return x == 0 ? 1 : x;
  }
}
