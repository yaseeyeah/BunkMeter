/// One row in an editable grade scale (e.g. O -> 10.0, A+ -> 9.0).
class GradeScaleEntry {
  const GradeScaleEntry({
    required this.letter,
    required this.minScore,
    required this.gradePoint,
  });

  final String letter;
  final double minScore;
  final double gradePoint;

  static const List<GradeScaleEntry> defaultTenPointScale = [
    GradeScaleEntry(letter: 'O', minScore: 90, gradePoint: 10.0),
    GradeScaleEntry(letter: 'A+', minScore: 80, gradePoint: 9.0),
    GradeScaleEntry(letter: 'A', minScore: 70, gradePoint: 8.0),
    GradeScaleEntry(letter: 'B+', minScore: 60, gradePoint: 7.0),
    GradeScaleEntry(letter: 'B', minScore: 55, gradePoint: 6.0),
    GradeScaleEntry(letter: 'C', minScore: 50, gradePoint: 5.0),
    GradeScaleEntry(letter: 'P', minScore: 40, gradePoint: 4.0),
    GradeScaleEntry(letter: 'F', minScore: 0, gradePoint: 0.0),
  ];
}

/// Course grade entry for SGPA computation.
class CourseGradeInput {
  const CourseGradeInput({
    required this.credits,
    required this.gradePoint,
  });

  final double credits;
  final double gradePoint;
}

/// Summary of an already-completed semester for cumulative CGPA.
class SemesterGpaRecord {
  const SemesterGpaRecord({
    required this.credits,
    required this.sgpa,
  });

  final double credits;
  final double sgpa;
}

/// Individual assessment entry for internal marks calculation.
class InternalAssessmentInput {
  const InternalAssessmentInput({
    required this.obtainedMarks,
    required this.maxMarks,
    required this.weightPercent,
  });

  final double obtainedMarks;
  final double maxMarks;
  final double weightPercent;
}

class InternalMarksSummary {
  const InternalMarksSummary({
    required this.weightedObtained,
    required this.totalWeight,
    required this.percentage,
  });

  final double weightedObtained;
  final double totalWeight;
  final double percentage;
}

/// Pure-Dart SGPA, CGPA, and internal marks calculators.
class GradesCalculator {
  const GradesCalculator._();

  static double calculateSgpa(List<CourseGradeInput> courses) {
    var totalCredits = 0.0;
    var weightedPoints = 0.0;
    for (final c in courses) {
      if (c.credits <= 0) continue;
      totalCredits += c.credits;
      weightedPoints += c.credits * c.gradePoint;
    }
    if (totalCredits <= 0) return 0.0;
    return weightedPoints / totalCredits;
  }

  static double calculateCgpa(List<SemesterGpaRecord> semesters) {
    var totalCredits = 0.0;
    var weightedPoints = 0.0;
    for (final s in semesters) {
      if (s.credits <= 0) continue;
      totalCredits += s.credits;
      weightedPoints += s.credits * s.sgpa;
    }
    if (totalCredits <= 0) return 0.0;
    return weightedPoints / totalCredits;
  }

  static InternalMarksSummary calculateInternals(
    List<InternalAssessmentInput> entries,
  ) {
    var weightedObtained = 0.0;
    var totalWeight = 0.0;

    for (final e in entries) {
      if (e.maxMarks <= 0 || e.weightPercent <= 0) continue;
      final ratio = (e.obtainedMarks / e.maxMarks).clamp(0.0, 1.0);
      weightedObtained += ratio * e.weightPercent;
      totalWeight += e.weightPercent;
    }

    final pct = totalWeight <= 0 ? 0.0 : (weightedObtained / totalWeight) * 100.0;
    return InternalMarksSummary(
      weightedObtained: weightedObtained,
      totalWeight: totalWeight,
      percentage: pct,
    );
  }
}
