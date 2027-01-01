import '../models/enums.dart';
import '../models/schedule_models.dart';

enum ParseIssueSeverity { error, warning }

/// Diagnostic emitted by [MarkdownTimetableParser] with a 1-based [lineNumber].
class ParseIssue {
  const ParseIssue({
    required this.lineNumber,
    required this.message,
    this.severity = ParseIssueSeverity.error,
  });

  final int lineNumber;
  final String message;
  final ParseIssueSeverity severity;

  bool get isError => severity == ParseIssueSeverity.error;

  @override
  String toString() =>
      'Line $lineNumber (${severity.name}): $message';
}

/// Parsed subject entry prior to database persistence.
class ParsedSubject {
  const ParsedSubject({
    required this.code,
    required this.name,
    required this.type,
    required this.faculty,
    required this.minBps,
    this.sessionUnits = 1,
    this.lineNumber = 0,
  });

  final String code;
  final String name;
  final SubjectType type;
  final String faculty;
  final int minBps;
  final int sessionUnits;
  final int lineNumber;
}

/// Parsed weekly timetable slot referencing [subjectCode].
class ParsedSlot {
  const ParsedSlot({
    required this.dayOfWeek,
    required this.startMinutes,
    required this.endMinutes,
    required this.subjectCode,
    required this.room,
    this.lineNumber = 0,
  });

  final int dayOfWeek;
  final int startMinutes;
  final int endMinutes;
  final String subjectCode;
  final String room;
  final int lineNumber;

  String get timeRange => '${_fmt(startMinutes)}-${_fmt(endMinutes)}';

  static String _fmt(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }
}

/// Result of parsing a Markdown timetable document.
class ParsedTimetable {
  const ParsedTimetable({
    required this.semesterName,
    required this.startDate,
    required this.endDate,
    required this.defaultMinBps,
    required this.workingDaysMask,
    required this.subjects,
    required this.slots,
    required this.issues,
  });

  final String semesterName;
  final LocalDate? startDate;
  final LocalDate? endDate;
  final int defaultMinBps;
  final int workingDaysMask;
  final List<ParsedSubject> subjects;
  final List<ParsedSlot> slots;
  final List<ParseIssue> issues;

  bool get hasErrors => issues.any((i) => i.isError);
  List<ParseIssue> get errors =>
      issues.where((i) => i.isError).toList(growable: false);
  List<ParseIssue> get warnings =>
      issues.where((i) => !i.isError).toList(growable: false);
}

/// Pure-Dart Markdown timetable parser, serializer, and canonical template.
class MarkdownTimetableParser {
  const MarkdownTimetableParser._();

  static const String sampleTemplate = '''# Semester: S4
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
''';

  static const Map<String, int> _dayNames = {
    'monday': DateTime.monday,
    'mon': DateTime.monday,
    'tuesday': DateTime.tuesday,
    'tue': DateTime.tuesday,
    'tues': DateTime.tuesday,
    'wednesday': DateTime.wednesday,
    'wed': DateTime.wednesday,
    'thursday': DateTime.thursday,
    'thu': DateTime.thursday,
    'thur': DateTime.thursday,
    'thurs': DateTime.thursday,
    'friday': DateTime.friday,
    'fri': DateTime.friday,
    'saturday': DateTime.saturday,
    'sat': DateTime.saturday,
    'sunday': DateTime.sunday,
    'sun': DateTime.sunday,
  };

  static const List<String> _fullDayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static ParsedTimetable parse(String input) {
    final normalized = input.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final lines = normalized.split('\n');
    final issues = <ParseIssue>[];

    var semesterName = '';
    LocalDate? startDate;
    LocalDate? endDate;
    var defaultMinBps = 7500;
    var hasMinLine = false;
    int? explicitWorkingDaysMask;

    final subjects = <ParsedSubject>[];
    final subjectByUpperCode = <String, ParsedSubject>{};
    final slots = <ParsedSlot>[];

    String? currentSection;
    int? currentDayOfWeek;
    List<String>? currentHeaders;
    var sawSeparator = false;
    var sawSubjectsSection = false;

    for (var idx = 0; idx < lines.length; idx++) {
      final lineNumber = idx + 1;
      final raw = lines[idx];
      final line = raw.trim();

      if (line.isEmpty) continue;

      // Top-level heading: # Semester: S4
      if (line.startsWith('# ') && !line.startsWith('## ')) {
        final heading = line.substring(2).trim();
        final match = RegExp(
          r'^semester\s*:\s*(.+)$',
          caseSensitive: false,
        ).firstMatch(heading);
        if (match == null) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Expected "# Semester: <name>"',
            ),
          );
        } else {
          final name = match.group(1)!.trim();
          if (name.isEmpty) {
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message: 'Semester name cannot be empty',
              ),
            );
          } else {
            semesterName = name;
          }
        }
        continue;
      }

      // Section heading: ## Subjects or ## Monday
      if (line.startsWith('## ')) {
        final sectionTitle = line.substring(3).trim();
        currentHeaders = null;
        sawSeparator = false;

        if (sectionTitle.toLowerCase() == 'subjects') {
          currentSection = 'subjects';
          currentDayOfWeek = null;
          sawSubjectsSection = true;
        } else {
          final dow = _dayNames[sectionTitle.toLowerCase()];
          if (dow == null) {
            currentSection = 'unknown';
            currentDayOfWeek = null;
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message:
                    'Unknown section "## $sectionTitle" (expected "Subjects" or a weekday name)',
              ),
            );
          } else {
            currentSection = 'day';
            currentDayOfWeek = dow;
          }
        }
        continue;
      }

      // Metadata lines before first section.
      if (currentSection == null) {
        final kv = RegExp(r'^([A-Za-z ]+)\s*:\s*(.*)$').firstMatch(line);
        if (kv == null) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Unexpected line outside sections: "$line"',
            ),
          );
          continue;
        }
        final key = kv.group(1)!.trim().toLowerCase();
        final val = kv.group(2)!.trim();
        switch (key) {
          case 'start':
            final parsed = LocalDate.tryParse(val);
            if (parsed == null) {
              issues.add(
                ParseIssue(
                  lineNumber: lineNumber,
                  message: 'Invalid Start date "$val" (use YYYY-MM-DD)',
                ),
              );
            } else {
              startDate = parsed;
            }
          case 'end':
            final parsed = LocalDate.tryParse(val);
            if (parsed == null) {
              issues.add(
                ParseIssue(
                  lineNumber: lineNumber,
                  message: 'Invalid End date "$val" (use YYYY-MM-DD)',
                ),
              );
            } else {
              endDate = parsed;
            }
          case 'minimum':
            final bps = _parsePercentToBps(val);
            if (bps == null) {
              issues.add(
                ParseIssue(
                  lineNumber: lineNumber,
                  message: 'Invalid Minimum percentage "$val" (must be 0..100)',
                ),
              );
            } else {
              defaultMinBps = bps;
              hasMinLine = true;
            }
          case 'working days':
            final mask = _parseWorkingDays(val);
            if (mask == null) {
              issues.add(
                ParseIssue(
                  lineNumber: lineNumber,
                  message: 'Invalid Working Days list "$val"',
                ),
              );
            } else {
              explicitWorkingDaysMask = mask;
            }
          default:
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message: 'Unrecognized metadata key "${kv.group(1)!.trim()}"',
                severity: ParseIssueSeverity.warning,
              ),
            );
        }
        continue;
      }

      if (currentSection == 'unknown') continue;

      // Table lines.
      if (!line.startsWith('|') || !line.endsWith('|')) {
        issues.add(
          ParseIssue(
            lineNumber: lineNumber,
            message: 'Expected Markdown table row starting and ending with "|"',
          ),
        );
        continue;
      }

      final cells = _splitTableRow(line);
      if (currentHeaders == null) {
        currentHeaders = cells.map((c) => c.toLowerCase()).toList();
        if (currentSection == 'subjects') {
          if (currentHeaders.length < 5 ||
              currentHeaders[0] != 'code' ||
              currentHeaders[1] != 'name') {
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message:
                    'Subjects table header must start with "| Code | Name | Type | Faculty | Minimum |"',
              ),
            );
          }
        } else if (currentSection == 'day') {
          if (currentHeaders.length < 3 ||
              currentHeaders[0] != 'time' ||
              currentHeaders[1] != 'code') {
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message:
                    'Day table header must start with "| Time | Code | Room |"',
              ),
            );
          }
        }
        continue;
      }

      if (!sawSeparator && _isSeparatorRow(cells)) {
        sawSeparator = true;
        continue;
      }

      if (cells.length != currentHeaders.length) {
        issues.add(
          ParseIssue(
            lineNumber: lineNumber,
            message:
                'Expected ${currentHeaders.length} columns but found ${cells.length}',
          ),
        );
        continue;
      }

      if (currentSection == 'subjects') {
        final code = cells[0].trim();
        final name = cells[1].trim();
        final typeRaw = cells[2].trim();
        final faculty = cells[3].trim();
        final minRaw = cells[4].trim();

        if (code.isEmpty) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Subject Code cannot be empty',
            ),
          );
          continue;
        }
        if (name.isEmpty) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Subject Name for "$code" cannot be empty',
            ),
          );
          continue;
        }
        final upperCode = code.toUpperCase();
        if (subjectByUpperCode.containsKey(upperCode)) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Duplicate subject code "$code"',
            ),
          );
          continue;
        }

        var subjectMinBps = defaultMinBps;
        if (minRaw.isNotEmpty) {
          final parsedMin = _parsePercentToBps(minRaw);
          if (parsedMin == null) {
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message:
                    'Invalid Minimum "$minRaw" for "$code" (must be 0..100)',
              ),
            );
            continue;
          }
          subjectMinBps = parsedMin;
        }

        var sessionUnits = 1;
        final unitsColIdx = currentHeaders.indexOf('units');
        if (unitsColIdx != -1) {
          final unitsRaw = cells[unitsColIdx].trim();
          if (unitsRaw.isNotEmpty) {
            final parsedUnits = int.tryParse(unitsRaw);
            if (parsedUnits == null || parsedUnits < 1 || parsedUnits > 12) {
              issues.add(
                ParseIssue(
                  lineNumber: lineNumber,
                  message:
                      'Invalid Units "$unitsRaw" for "$code" (must be 1..12)',
                ),
              );
              continue;
            }
            sessionUnits = parsedUnits;
          }
        }

        final subj = ParsedSubject(
          code: code,
          name: name,
          type: SubjectType.fromString(typeRaw),
          faculty: faculty,
          minBps: subjectMinBps,
          sessionUnits: sessionUnits,
          lineNumber: lineNumber,
        );
        subjects.add(subj);
        subjectByUpperCode[upperCode] = subj;
      } else if (currentSection == 'day' && currentDayOfWeek != null) {
        final timeRaw = cells[0].trim();
        final codeRaw = cells[1].trim();
        final room = cells[2].trim();

        final range = _parseTimeRange(timeRaw);
        if (range == null) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message:
                  'Invalid time range "$timeRaw" (expected HH:MM-HH:MM with end > start)',
            ),
          );
          continue;
        }

        if (codeRaw.isEmpty) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Subject Code in timetable row cannot be empty',
            ),
          );
          continue;
        }

        final matchedSubj = subjectByUpperCode[codeRaw.toUpperCase()];
        if (matchedSubj == null) {
          issues.add(
            ParseIssue(
              lineNumber: lineNumber,
              message: 'Unknown subject code "$codeRaw" (not listed in Subjects)',
            ),
          );
          continue;
        }

        // Warn on overlapping slots on the same weekday.
        for (final existing in slots) {
          if (existing.dayOfWeek == currentDayOfWeek &&
              range.$1 < existing.endMinutes &&
              range.$2 > existing.startMinutes) {
            issues.add(
              ParseIssue(
                lineNumber: lineNumber,
                message:
                    'Overlaps with ${existing.subjectCode} (${existing.timeRange})',
                severity: ParseIssueSeverity.warning,
              ),
            );
            break;
          }
        }

        slots.add(
          ParsedSlot(
            dayOfWeek: currentDayOfWeek,
            startMinutes: range.$1,
            endMinutes: range.$2,
            subjectCode: matchedSubj.code,
            room: room,
            lineNumber: lineNumber,
          ),
        );
      }
    }

    // Document-level validations.
    if (semesterName.isEmpty) {
      issues.add(
        const ParseIssue(
          lineNumber: 1,
          message: 'Missing "# Semester: <name>" header',
        ),
      );
    }
    if (startDate == null) {
      issues.add(
        const ParseIssue(
          lineNumber: 1,
          message: 'Missing "Start: YYYY-MM-DD"',
        ),
      );
    }
    if (endDate == null) {
      issues.add(
        const ParseIssue(
          lineNumber: 1,
          message: 'Missing "End: YYYY-MM-DD"',
        ),
      );
    }
    if (startDate != null && endDate != null && endDate.isBefore(startDate)) {
      issues.add(
        const ParseIssue(
          lineNumber: 1,
          message: 'End date cannot be earlier than Start date',
        ),
      );
    }
    if (!hasMinLine) {
      issues.add(
        const ParseIssue(
          lineNumber: 1,
          message: 'No "Minimum:" specified; defaulting to 75%',
          severity: ParseIssueSeverity.warning,
        ),
      );
    }
    if (!sawSubjectsSection || subjects.isEmpty) {
      issues.add(
        const ParseIssue(
          lineNumber: 1,
          message: 'At least one subject is required under "## Subjects"',
        ),
      );
    }

    // Infer working days from Mon..Fri union scheduled days if not explicitly set.
    var workingMask = explicitWorkingDaysMask ?? SemesterConfig.monToFriMask;
    if (explicitWorkingDaysMask == null) {
      for (final slot in slots) {
        workingMask |= 1 << (slot.dayOfWeek - 1);
      }
    }

    return ParsedTimetable(
      semesterName: semesterName,
      startDate: startDate,
      endDate: endDate,
      defaultMinBps: defaultMinBps,
      workingDaysMask: workingMask,
      subjects: subjects,
      slots: slots,
      issues: issues,
    );
  }

  /// Serializes a semester, subjects, and timetable slots back to Markdown.
  static String exportToMarkdown({
    required SemesterConfig semester,
    required List<SubjectConfig> subjects,
    required List<TimetableSlotConfig> slots,
  }) {
    final buf = StringBuffer();
    buf.writeln('# Semester: ${semester.name}');
    buf.writeln('Start: ${semester.startDate.toIso()}');
    buf.writeln('End: ${semester.endDate.toIso()}');
    buf.writeln('Minimum: ${_formatMin(semester.defaultMinBps)}');
    buf.writeln();

    final includeUnits = subjects.any((s) => s.sessionUnits != 1);
    buf.writeln('## Subjects');
    if (includeUnits) {
      buf.writeln('| Code | Name | Type | Faculty | Minimum | Units |');
      buf.writeln('|------|------|------|---------|---------|-------|');
    } else {
      buf.writeln('| Code | Name | Type | Faculty | Minimum |');
      buf.writeln('|------|------|------|---------|---------|');
    }

    final subjById = <int, SubjectConfig>{};
    for (final s in subjects) {
      subjById[s.id] = s;
      final minStr = _formatMin(s.effectiveMinBps(semester.defaultMinBps));
      if (includeUnits) {
        buf.writeln(
          '| ${s.code} | ${s.name} | ${s.type.label} | ${s.faculty} | $minStr | ${s.sessionUnits} |',
        );
      } else {
        buf.writeln(
          '| ${s.code} | ${s.name} | ${s.type.label} | ${s.faculty} | $minStr |',
        );
      }
    }

    for (var dow = 1; dow <= 7; dow++) {
      final daySlots = slots
          .where((sl) => sl.isActive && sl.dayOfWeek == dow)
          .toList()
        ..sort((a, b) => a.startMinutes.compareTo(b.startMinutes));
      if (daySlots.isEmpty) continue;

      buf.writeln();
      buf.writeln('## ${_fullDayNames[dow - 1]}');
      buf.writeln('| Time | Code | Room |');
      buf.writeln('|------|------|------|');
      for (final slot in daySlots) {
        final code = subjById[slot.subjectId]?.code ?? '?';
        final time =
            '${ParsedSlot._fmt(slot.startMinutes)}-${ParsedSlot._fmt(slot.endMinutes)}';
        buf.writeln('| $time | $code | ${slot.room} |');
      }
    }

    return buf.toString();
  }

  static List<String> _splitTableRow(String line) {
    final inner = line.substring(1, line.length - 1);
    return inner.split('|').map((c) => c.trim()).toList();
  }

  static bool _isSeparatorRow(List<String> cells) {
    return cells.every((c) => RegExp(r'^:?-{2,}:?$').hasMatch(c));
  }

  static int? _parsePercentToBps(String raw) {
    final cleaned = raw.replaceAll('%', '').trim();
    final value = double.tryParse(cleaned);
    if (value == null || value.isNaN || value < 0 || value > 100) return null;
    return (value * 100).round();
  }

  static (int, int)? _parseTimeRange(String raw) {
    final match = RegExp(
      r'^(\d{1,2}):(\d{2})\s*-\s*(\d{1,2}):(\d{2})$',
    ).firstMatch(raw.trim());
    if (match == null) return null;

    final sh = int.parse(match.group(1)!);
    final sm = int.parse(match.group(2)!);
    final eh = int.parse(match.group(3)!);
    final em = int.parse(match.group(4)!);

    if (sh > 23 || sm > 59 || eh > 23 || em > 59) return null;
    final start = sh * 60 + sm;
    final end = eh * 60 + em;
    if (end <= start) return null;
    return (start, end);
  }

  static int? _parseWorkingDays(String raw) {
    final parts = raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty);
    var mask = 0;
    for (final p in parts) {
      final dow = _dayNames[p.toLowerCase()];
      if (dow == null) return null;
      mask |= 1 << (dow - 1);
    }
    return mask == 0 ? null : mask;
  }

  static String _formatMin(int bps) {
    if (bps % 100 == 0) return '${bps ~/ 100}';
    return (bps / 100.0).toStringAsFixed(1);
  }
}
