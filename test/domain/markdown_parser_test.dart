import 'package:attend_flow/domain/calculations/grades_calculator.dart';
import 'package:attend_flow/domain/models/enums.dart';
import 'package:attend_flow/domain/models/schedule_models.dart';
import 'package:attend_flow/domain/parsers/markdown_timetable_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MarkdownTimetableParser', () {
    test('parses the canonical sample template cleanly without errors', () {
      final parsed = MarkdownTimetableParser.parse(
        MarkdownTimetableParser.sampleTemplate,
      );

      expect(parsed.hasErrors, isFalse);
      expect(parsed.semesterName, 'S4');
      expect(parsed.startDate, LocalDate(2027, 1, 4));
      expect(parsed.endDate, LocalDate(2027, 5, 15));
      expect(parsed.defaultMinBps, 7500);

      expect(parsed.subjects.length, 2);
      expect(parsed.subjects[0].code, 'MA201');
      expect(parsed.subjects[0].type, SubjectType.theory);
      expect(parsed.subjects[0].minBps, 7500);
      expect(parsed.subjects[1].code, 'CS202L');
      expect(parsed.subjects[1].type, SubjectType.lab);
      expect(parsed.subjects[1].minBps, 8000);

      expect(parsed.slots.length, 2);
      expect(parsed.slots[0].dayOfWeek, DateTime.monday);
      expect(parsed.slots[0].startMinutes, 540);
      expect(parsed.slots[0].endMinutes, 600);
      expect(parsed.slots[0].room, 'R12');
      expect(parsed.slots[1].subjectCode, 'CS202L');
      expect(parsed.slots[1].room, 'Lab 1');
    });

    test('reports accurate 1-based line numbers for syntax and reference errors', () {
      const broken = '''# Semester: S4
Start: 2027-02-30
End: 2027-01-01
Minimum: 120

## Subjects
| Code | Name | Type | Faculty | Minimum |
|------|------|------|---------|---------|
| MA201 | Mathematics | Theory | Dr. A | 75 |
| MA201 | Duplicate | Theory | Dr. B | 75 |

## Monday
| Time | Code | Room |
|------|------|------|
| 25:00-26:00 | MA201 | R12 |
| 09:00-10:00 | CS999 | R13 |

## Funday
| Time | Code | Room |
''';

      final parsed = MarkdownTimetableParser.parse(broken);
      expect(parsed.hasErrors, isTrue);

      final errorsByLine = <int, String>{
        for (final e in parsed.errors) e.lineNumber: e.message,
      };
      expect(errorsByLine[2], contains('Invalid Start date'));
      expect(errorsByLine[4], contains('Invalid Minimum'));
      expect(errorsByLine[10], contains('Duplicate subject code'));
      expect(errorsByLine[15], contains('Invalid time range'));
      expect(errorsByLine[16], contains('Unknown subject code "CS999"'));
      expect(errorsByLine[18], contains('Unknown section "## Funday"'));
    });

    test('round-trip exports and re-parses semester with custom units', () {
      final sem = SemesterConfig(
        id: 1,
        name: 'S5',
        startDate: LocalDate(2027, 7, 1),
        endDate: LocalDate(2027, 11, 20),
        defaultMinBps: 7500,
        workingDaysMask: SemesterConfig.monToFriMask,
      );
      const subjects = [
        SubjectConfig(
          id: 1,
          code: 'CS301',
          name: 'Operating Systems',
          type: SubjectType.theory,
          faculty: 'Prof. X',
          sessionUnits: 1,
        ),
        SubjectConfig(
          id: 2,
          code: 'CS302L',
          name: 'OS Lab',
          type: SubjectType.lab,
          faculty: 'Prof. Y',
          minBpsOverride: 8000,
          sessionUnits: 2,
        ),
      ];
      const slots = [
        TimetableSlotConfig(
          id: 1,
          subjectId: 1,
          dayOfWeek: DateTime.tuesday,
          startMinutes: 600,
          endMinutes: 660,
          room: 'LH-3',
        ),
        TimetableSlotConfig(
          id: 2,
          subjectId: 2,
          dayOfWeek: DateTime.thursday,
          startMinutes: 840,
          endMinutes: 960,
          room: 'SysLab',
        ),
      ];

      final md = MarkdownTimetableParser.exportToMarkdown(
        semester: sem,
        subjects: subjects,
        slots: slots,
      );
      final reparsed = MarkdownTimetableParser.parse(md);

      expect(reparsed.hasErrors, isFalse);
      expect(reparsed.semesterName, 'S5');
      expect(reparsed.subjects[1].sessionUnits, 2);
      expect(reparsed.subjects[1].minBps, 8000);
      expect(reparsed.slots.length, 2);
      expect(reparsed.slots[0].dayOfWeek, DateTime.tuesday);
      expect(reparsed.slots[1].dayOfWeek, DateTime.thursday);
    });
  });

  group('GradesCalculator', () {
    test('computes SGPA, CGPA, and internal marks accurately', () {
      final sgpa = GradesCalculator.calculateSgpa([
        const CourseGradeInput(credits: 4, gradePoint: 9.0),
        const CourseGradeInput(credits: 3, gradePoint: 8.0),
        const CourseGradeInput(credits: 2, gradePoint: 10.0),
      ]);
      expect(sgpa, closeTo(80.0 / 9.0, 0.0001));

      final cgpa = GradesCalculator.calculateCgpa([
        const SemesterGpaRecord(credits: 20, sgpa: 8.5),
        const SemesterGpaRecord(credits: 22, sgpa: 9.0),
      ]);
      expect(cgpa, closeTo((20 * 8.5 + 22 * 9.0) / 42.0, 0.0001));

      final internals = GradesCalculator.calculateInternals([
        const InternalAssessmentInput(
          obtainedMarks: 18,
          maxMarks: 20,
          weightPercent: 20,
        ),
        const InternalAssessmentInput(
          obtainedMarks: 24,
          maxMarks: 30,
          weightPercent: 30,
        ),
      ]);
      expect(internals.weightedObtained, closeTo(42.0, 0.001));
      expect(internals.totalWeight, closeTo(50.0, 0.001));
      expect(internals.percentage, closeTo(84.0, 0.001));
    });
  });
}
