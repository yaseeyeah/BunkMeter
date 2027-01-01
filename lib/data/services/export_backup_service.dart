import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/calculations/headroom_calculator.dart';
import '../../domain/models/schedule_models.dart';
import '../db/app_database.dart';
import '../repositories/attendance_repository.dart';

class ExportBackupService {
  const ExportBackupService._();

  /// Generates a CSV attendance report string for [semesterId].
  static Future<String> generateCsvReport({
    required AttendanceRepository repo,
    required int semesterId,
  }) async {
    final sem = await (repo.db.select(repo.db.semesters)
          ..where((s) => s.id.equals(semesterId)))
        .getSingleOrNull();
    if (sem == null) return '';

    final summaries = await repo.computeSemesterSummaries(
      semesterId: semesterId,
      asOfDate: LocalDate.fromDateTime(DateTime.now()),
    );
    final sessions = await (repo.db.select(repo.db.classSessions)
          ..where((c) => c.semesterId.equals(semesterId))
          ..orderBy([(c) => OrderingTerm.asc(c.date)]))
        .get();
    final subjById = {for (final s in summaries) s.subject.id: s.subject};

    final buf = StringBuffer();
    buf.writeln('Semester,${_csv(sem.name)},${sem.startDate},${sem.endDate}');
    buf.writeln();
    buf.writeln(
      'Code,Subject,Type,AttendedHours,HeldHours,Percentage,TargetPercent,Status,Headroom,BestPossiblePercent,WorstPossiblePercent',
    );
    for (final s in summaries) {
      final hr = s.headroom;
      buf.writeln(
        [
          _csv(s.subject.code),
          _csv(s.subject.name),
          _csv(s.subject.type.label),
          (hr.attendedHalfUnits / 2.0).toStringAsFixed(1),
          (hr.heldHalfUnits / 2.0).toStringAsFixed(1),
          hr.heldHalfUnits == 0 ? '0.0' : hr.percentage.toStringAsFixed(1),
          hr.minPercent.toStringAsFixed(1),
          _csv(hr.health.label),
          _csv(hr.summaryText),
          s.bestPossiblePercent.toStringAsFixed(1),
          s.worstPossiblePercent.toStringAsFixed(1),
        ].join(','),
      );
    }

    buf.writeln();
    buf.writeln('Date,Time,SubjectCode,Kind,Status,Room,Note');
    for (final rec in sessions) {
      final code = subjById[rec.subjectId]?.code ?? '';
      final time = '${_fmt(rec.startMinutes)}-${_fmt(rec.endMinutes)}';
      buf.writeln(
        [
          rec.date,
          time,
          _csv(code),
          rec.sessionKind,
          rec.status,
          _csv(rec.room),
          _csv(rec.note ?? ''),
        ].join(','),
      );
    }
    return buf.toString();
  }

  /// Generates a formatted PDF attendance report bytes for [semesterId].
  static Future<Uint8List> generatePdfReport({
    required AttendanceRepository repo,
    required int semesterId,
  }) async {
    final sem = await (repo.db.select(repo.db.semesters)
          ..where((s) => s.id.equals(semesterId)))
        .getSingleOrNull();
    final summaries = await repo.computeSemesterSummaries(
      semesterId: semesterId,
      asOfDate: LocalDate.fromDateTime(DateTime.now()),
    );
    final leaveLogs = await (repo.db.select(repo.db.leaveLogs)
          ..where((l) => l.semesterId.equals(semesterId))
          ..orderBy([(l) => OrderingTerm.desc(l.createdAt)]))
        .get();

    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  _pdfSafe('Attendance Report - ${sem?.name ?? ''}'),
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  '${sem?.startDate ?? ''} to ${sem?.endDate ?? ''}',
                  style: const pw.TextStyle(fontSize: 11),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headers: const [
              'Code',
              'Subject',
              'Attended/Held',
              'Current %',
              'Min %',
              'Headroom',
              'Best / Worst',
            ],
            data: [
              for (final s in summaries)
                [
                  _pdfSafe(s.subject.code),
                  _pdfSafe(s.subject.name),
                  '${(s.headroom.attendedHalfUnits / 2).toStringAsFixed(1)}/${(s.headroom.heldHalfUnits / 2).toStringAsFixed(1)}h',
                  s.headroom.heldHalfUnits == 0
                      ? '--'
                      : '${s.headroom.percentage.toStringAsFixed(1)}%',
                  HeadroomCalculator.formatPercent(s.headroom.minBps),
                  _pdfSafe(s.headroom.summaryText),
                  '${s.bestPossiblePercent.toStringAsFixed(0)}% / ${s.worstPossiblePercent.toStringAsFixed(0)}%',
                ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
            cellAlignment: pw.Alignment.centerLeft,
            cellPadding: const pw.EdgeInsets.all(6),
          ),
          if (leaveLogs.isNotEmpty) ...[
            pw.SizedBox(height: 18),
            pw.Text(
              'Leave Log',
              style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            for (final log in leaveLogs)
              pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 4),
                child: pw.Text(
                  _pdfSafe(
                    '- ${log.startDate} to ${log.endDate} (${log.leaveType}): ${log.title}${log.reason.isEmpty ? '' : ' - ${log.reason}'}',
                  ),
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ),
          ],
        ],
      ),
    );
    return pdf.save();
  }

  /// Creates a portable ZIP backup containing all database tables + leave photos.
  static Future<File> createBackupZip(AppDatabase db) async {
    final payload = await exportDatabaseJson(db);
    final archive = Archive();

    final jsonBytes = utf8.encode(jsonEncode(payload));
    archive.addFile(ArchiveFile('backup.json', jsonBytes.length, jsonBytes));

    final leaves = await db.select(db.leaveLogs).get();
    for (final log in leaves) {
      final pathStr = log.attachmentPath;
      if (pathStr != null && pathStr.isNotEmpty) {
        final file = File(pathStr);
        if (await file.exists()) {
          final bytes = await file.readAsBytes();
          final name = p.basename(pathStr);
          archive.addFile(
            ArchiveFile('attachments/$name', bytes.length, bytes),
          );
        }
      }
    }

    final zipBytes = ZipEncoder().encode(archive);
    final dir = await getTemporaryDirectory();
    final outFile = File(
      p.join(
        dir.path,
        'bunkmeter_backup_${DateTime.now().millisecondsSinceEpoch}.zip',
      ),
    );
    await outFile.writeAsBytes(zipBytes ?? const <int>[]);
    return outFile;
  }

  static Future<Map<String, dynamic>> exportDatabaseJson(AppDatabase db) async {
    final sems = await db.select(db.semesters).get();
    final subjs = await db.select(db.subjects).get();
    final slots = await db.select(db.timetableSlots).get();
    final hols = await db.select(db.holidays).get();
    final leaves = await db.select(db.leaveLogs).get();
    final sessions = await db.select(db.classSessions).get();
    final planner = await db.select(db.plannerItems).get();
    final internals = await db.select(db.internalMarks).get();
    final scales = await db.select(db.gradeScales).get();
    final scaleEntries = await db.select(db.gradeScaleEntries).get();
    final pastSems = await db.select(db.pastSemesters).get();
    final subjGrades = await db.select(db.subjectGrades).get();
    final settings = await db.select(db.appSettingsTable).get();

    return {
      'schemaVersion': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'semesters': [
        for (final r in sems)
          {
            'id': r.id,
            'name': r.name,
            'startDate': r.startDate,
            'endDate': r.endDate,
            'defaultMinBps': r.defaultMinBps,
            'workingDaysMask': r.workingDaysMask,
            'isActive': r.isActive,
          },
      ],
      'subjects': [
        for (final r in subjs)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'code': r.code,
            'name': r.name,
            'type': r.type,
            'faculty': r.faculty,
            'colorValue': r.colorValue,
            'minBpsOverride': r.minBpsOverride,
            'sessionUnits': r.sessionUnits,
            'priorAttendedHalfUnits': r.priorAttendedHalfUnits,
            'priorHeldHalfUnits': r.priorHeldHalfUnits,
            'credits': r.credits,
            'sortOrder': r.sortOrder,
          },
      ],
      'timetableSlots': [
        for (final r in slots)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'subjectId': r.subjectId,
            'dayOfWeek': r.dayOfWeek,
            'startMinutes': r.startMinutes,
            'endMinutes': r.endMinutes,
            'room': r.room,
            'isActive': r.isActive,
          },
      ],
      'holidays': [
        for (final r in hols)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'date': r.date,
            'label': r.label,
          },
      ],
      'leaveLogs': [
        for (final r in leaves)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'title': r.title,
            'leaveType': r.leaveType,
            'startDate': r.startDate,
            'endDate': r.endDate,
            'reason': r.reason,
            'attachmentBasename':
                r.attachmentPath == null ? null : p.basename(r.attachmentPath!),
          },
      ],
      'classSessions': [
        for (final r in sessions)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'date': r.date,
            'timetableSlotId': r.timetableSlotId,
            'subjectId': r.subjectId,
            'originalSubjectId': r.originalSubjectId,
            'startMinutes': r.startMinutes,
            'endMinutes': r.endMinutes,
            'room': r.room,
            'unitsOverride': r.unitsOverride,
            'sessionKind': r.sessionKind,
            'rescheduledFromDate': r.rescheduledFromDate,
            'rescheduledFromSlotId': r.rescheduledFromSlotId,
            'status': r.status,
            'note': r.note,
            'leaveLogId': r.leaveLogId,
          },
      ],
      'plannerItems': [
        for (final r in planner)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'subjectId': r.subjectId,
            'kind': r.kind,
            'title': r.title,
            'description': r.description,
            'dueAt': r.dueAt.toIso8601String(),
            'reminderAt': r.reminderAt?.toIso8601String(),
            'isCompleted': r.isCompleted,
          },
      ],
      'internalMarks': [
        for (final r in internals)
          {
            'id': r.id,
            'subjectId': r.subjectId,
            'title': r.title,
            'obtainedMarks': r.obtainedMarks,
            'maxMarks': r.maxMarks,
            'weightPercent': r.weightPercent,
          },
      ],
      'gradeScales': [
        for (final r in scales)
          {'id': r.id, 'name': r.name, 'isDefault': r.isDefault},
      ],
      'gradeScaleEntries': [
        for (final r in scaleEntries)
          {
            'id': r.id,
            'scaleId': r.scaleId,
            'letter': r.letter,
            'minScore': r.minScore,
            'gradePoint': r.gradePoint,
            'sortOrder': r.sortOrder,
          },
      ],
      'pastSemesters': [
        for (final r in pastSems)
          {'id': r.id, 'name': r.name, 'credits': r.credits, 'sgpa': r.sgpa},
      ],
      'subjectGrades': [
        for (final r in subjGrades)
          {
            'id': r.id,
            'semesterId': r.semesterId,
            'subjectId': r.subjectId,
            'subjectName': r.subjectName,
            'credits': r.credits,
            'gradeLetter': r.gradeLetter,
            'gradePoint': r.gradePoint,
          },
      ],
      'appSettings': [
        for (final r in settings)
          {
            'id': r.id,
            'activeSemesterId': r.activeSemesterId,
            'latePolicy': r.latePolicy,
            'dutyLeavePolicy': r.dutyLeavePolicy,
            'medicalLeavePolicy': r.medicalLeavePolicy,
            'preClassReminderMinutes': r.preClassReminderMinutes,
            'postClassPromptEnabled': r.postClassPromptEnabled,
            'postClassDelayMinutes': r.postClassDelayMinutes,
            'eveningSummaryEnabled': r.eveningSummaryEnabled,
            'eveningSummaryMinutes': r.eveningSummaryMinutes,
            'criticalAlertEnabled': r.criticalAlertEnabled,
            'lowHeadroomWarningEnabled': r.lowHeadroomWarningEnabled,
            'themeMode': r.themeMode,
            'onboardingCompleted': r.onboardingCompleted,
          },
      ],
    };
  }

  /// Restores from a backup `.zip` file (or raw `.json` bytes).
  static Future<void> restoreFromBytes(
    AppDatabase db,
    Uint8List bytes, {
    Directory? attachmentDirOverride,
  }) async {
    Map<String, dynamic> payload;
    final restoredPaths = <String, String>{};

    // Detect ZIP magic header PK (0x50, 0x4B).
    if (bytes.length >= 2 && bytes[0] == 0x50 && bytes[1] == 0x4B) {
      final archive = ZipDecoder().decodeBytes(bytes);
      final jsonFile =
          archive.files.where((f) => f.name == 'backup.json').firstOrNull;
      if (jsonFile == null) {
        throw const FormatException('Invalid backup archive: missing backup.json');
      }
      payload = jsonDecode(utf8.decode(jsonFile.content as List<int>))
          as Map<String, dynamic>;

      final attachFiles = archive.files
          .where((f) => f.isFile && f.name.startsWith('attachments/'))
          .toList();
      if (attachFiles.isNotEmpty) {
        final attachDir = attachmentDirOverride ??
            Directory(
              p.join(
                (await getApplicationDocumentsDirectory()).path,
                'leave_attachments',
              ),
            );
        if (!await attachDir.exists()) {
          await attachDir.create(recursive: true);
        }

        for (final file in attachFiles) {
          final base = p.basename(file.name);
          final out = File(p.join(attachDir.path, base));
          await out.writeAsBytes(file.content as List<int>);
          restoredPaths[base] = out.path;
        }
      }
    } else {
      payload = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    }

    if (payload['schemaVersion'] != 1) {
      throw const FormatException('Unsupported backup schema version');
    }

    await db.transaction(() async {
      // Clear child tables before parents.
      await db.delete(db.subjectGrades).go();
      await db.delete(db.pastSemesters).go();
      await db.delete(db.gradeScaleEntries).go();
      await db.delete(db.gradeScales).go();
      await db.delete(db.internalMarks).go();
      await db.delete(db.plannerItems).go();
      await db.delete(db.classSessions).go();
      await db.delete(db.leaveLogs).go();
      await db.delete(db.holidays).go();
      await db.delete(db.timetableSlots).go();
      await db.delete(db.subjects).go();
      await db.delete(db.semesters).go();
      await db.delete(db.appSettingsTable).go();

      for (final m in (payload['semesters'] as List? ?? const [])) {
        await db.into(db.semesters).insert(
              SemestersCompanion.insert(
                id: Value(m['id'] as int),
                name: m['name'] as String,
                startDate: m['startDate'] as String,
                endDate: m['endDate'] as String,
                defaultMinBps: Value(m['defaultMinBps'] as int),
                workingDaysMask: Value(m['workingDaysMask'] as int),
                isActive: Value(m['isActive'] as bool),
              ),
            );
      }

      for (final m in (payload['subjects'] as List? ?? const [])) {
        await db.into(db.subjects).insert(
              SubjectsCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                code: m['code'] as String,
                name: m['name'] as String,
                type: Value(m['type'] as String),
                faculty: Value(m['faculty'] as String),
                colorValue: Value(m['colorValue'] as int),
                minBpsOverride: Value(m['minBpsOverride'] as int?),
                sessionUnits: Value(m['sessionUnits'] as int),
                priorAttendedHalfUnits: Value(m['priorAttendedHalfUnits'] as int),
                priorHeldHalfUnits: Value(m['priorHeldHalfUnits'] as int),
                credits: Value((m['credits'] as num).toDouble()),
                sortOrder: Value(m['sortOrder'] as int),
              ),
            );
      }

      for (final m in (payload['timetableSlots'] as List? ?? const [])) {
        await db.into(db.timetableSlots).insert(
              TimetableSlotsCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                subjectId: m['subjectId'] as int,
                dayOfWeek: m['dayOfWeek'] as int,
                startMinutes: m['startMinutes'] as int,
                endMinutes: m['endMinutes'] as int,
                room: Value(m['room'] as String),
                isActive: Value(m['isActive'] as bool),
              ),
            );
      }

      for (final m in (payload['holidays'] as List? ?? const [])) {
        await db.into(db.holidays).insert(
              HolidaysCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                date: m['date'] as String,
                label: m['label'] as String,
              ),
            );
      }

      for (final m in (payload['leaveLogs'] as List? ?? const [])) {
        final base = m['attachmentBasename'] as String?;
        await db.into(db.leaveLogs).insert(
              LeaveLogsCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                title: m['title'] as String,
                leaveType: Value(m['leaveType'] as String),
                startDate: m['startDate'] as String,
                endDate: m['endDate'] as String,
                reason: Value(m['reason'] as String),
                attachmentPath:
                    Value(base == null ? null : restoredPaths[base]),
              ),
            );
      }

      for (final m in (payload['classSessions'] as List? ?? const [])) {
        await db.into(db.classSessions).insert(
              ClassSessionsCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                date: m['date'] as String,
                timetableSlotId: Value(m['timetableSlotId'] as int?),
                subjectId: m['subjectId'] as int,
                originalSubjectId: Value(m['originalSubjectId'] as int?),
                startMinutes: m['startMinutes'] as int,
                endMinutes: m['endMinutes'] as int,
                room: Value(m['room'] as String),
                unitsOverride: Value(m['unitsOverride'] as int?),
                sessionKind: Value(m['sessionKind'] as String),
                rescheduledFromDate: Value(m['rescheduledFromDate'] as String?),
                rescheduledFromSlotId: Value(m['rescheduledFromSlotId'] as int?),
                status: Value(m['status'] as String),
                note: Value(m['note'] as String?),
                leaveLogId: Value(m['leaveLogId'] as int?),
              ),
            );
      }

      for (final m in (payload['plannerItems'] as List? ?? const [])) {
        await db.into(db.plannerItems).insert(
              PlannerItemsCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                subjectId: Value(m['subjectId'] as int?),
                kind: Value(m['kind'] as String),
                title: m['title'] as String,
                description: Value(m['description'] as String),
                dueAt: DateTime.parse(m['dueAt'] as String),
                reminderAt: Value(
                  m['reminderAt'] == null
                      ? null
                      : DateTime.parse(m['reminderAt'] as String),
                ),
                isCompleted: Value(m['isCompleted'] as bool),
              ),
            );
      }

      for (final m in (payload['internalMarks'] as List? ?? const [])) {
        await db.into(db.internalMarks).insert(
              InternalMarksCompanion.insert(
                id: Value(m['id'] as int),
                subjectId: m['subjectId'] as int,
                title: m['title'] as String,
                obtainedMarks: (m['obtainedMarks'] as num).toDouble(),
                maxMarks: (m['maxMarks'] as num).toDouble(),
                weightPercent: (m['weightPercent'] as num).toDouble(),
              ),
            );
      }

      for (final m in (payload['gradeScales'] as List? ?? const [])) {
        await db.into(db.gradeScales).insert(
              GradeScalesCompanion.insert(
                id: Value(m['id'] as int),
                name: m['name'] as String,
                isDefault: Value(m['isDefault'] as bool),
              ),
            );
      }

      for (final m in (payload['gradeScaleEntries'] as List? ?? const [])) {
        await db.into(db.gradeScaleEntries).insert(
              GradeScaleEntriesCompanion.insert(
                id: Value(m['id'] as int),
                scaleId: m['scaleId'] as int,
                letter: m['letter'] as String,
                minScore: (m['minScore'] as num).toDouble(),
                gradePoint: (m['gradePoint'] as num).toDouble(),
                sortOrder: Value(m['sortOrder'] as int),
              ),
            );
      }

      for (final m in (payload['pastSemesters'] as List? ?? const [])) {
        await db.into(db.pastSemesters).insert(
              PastSemestersCompanion.insert(
                id: Value(m['id'] as int),
                name: m['name'] as String,
                credits: (m['credits'] as num).toDouble(),
                sgpa: (m['sgpa'] as num).toDouble(),
              ),
            );
      }

      for (final m in (payload['subjectGrades'] as List? ?? const [])) {
        await db.into(db.subjectGrades).insert(
              SubjectGradesCompanion.insert(
                id: Value(m['id'] as int),
                semesterId: m['semesterId'] as int,
                subjectId: Value(m['subjectId'] as int?),
                subjectName: m['subjectName'] as String,
                credits: (m['credits'] as num).toDouble(),
                gradeLetter: m['gradeLetter'] as String,
                gradePoint: (m['gradePoint'] as num).toDouble(),
              ),
            );
      }

      for (final m in (payload['appSettings'] as List? ?? const [])) {
        await db.into(db.appSettingsTable).insert(
              AppSettingsTableCompanion.insert(
                id: Value(m['id'] as int),
                activeSemesterId: Value(m['activeSemesterId'] as int?),
                latePolicy: Value(m['latePolicy'] as String),
                dutyLeavePolicy: Value(m['dutyLeavePolicy'] as String),
                medicalLeavePolicy: Value(m['medicalLeavePolicy'] as String),
                preClassReminderMinutes:
                    Value(m['preClassReminderMinutes'] as int),
                postClassPromptEnabled:
                    Value(m['postClassPromptEnabled'] as bool),
                postClassDelayMinutes: Value(m['postClassDelayMinutes'] as int),
                eveningSummaryEnabled: Value(m['eveningSummaryEnabled'] as bool),
                eveningSummaryMinutes: Value(m['eveningSummaryMinutes'] as int),
                criticalAlertEnabled: Value(m['criticalAlertEnabled'] as bool),
                lowHeadroomWarningEnabled:
                    Value(m['lowHeadroomWarningEnabled'] as bool),
                themeMode: Value(m['themeMode'] as String),
                onboardingCompleted: Value(m['onboardingCompleted'] as bool),
              ),
            );
      }
    });
  }

  static String _pdfSafe(String val) {
    return val
        .replaceAll('—', '-')
        .replaceAll('–', '-')
        .replaceAll('•', '-')
        .replaceAll('→', '->')
        .replaceAll('’', "'")
        .replaceAll('‘', "'")
        .replaceAll('“', '"')
        .replaceAll('”', '"')
        .replaceAll(RegExp(r'[^\x00-\xFF]'), '?');
  }

  static String _csv(String val) {
    if (val.contains(',') || val.contains('"') || val.contains('\n')) {
      return '"${val.replaceAll('"', '""')}"';
    }
    return val;
  }

  static String _fmt(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }
}
