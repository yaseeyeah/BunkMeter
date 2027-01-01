import 'dart:convert';
import 'package:archive/archive.dart';
import 'package:attend_flow/data/db/app_database.dart';
import 'package:attend_flow/data/repositories/attendance_repository.dart';
import 'package:attend_flow/data/services/export_backup_service.dart';
import 'package:attend_flow/domain/models/enums.dart';
import 'package:attend_flow/domain/models/schedule_models.dart';
import 'package:attend_flow/domain/parsers/markdown_timetable_parser.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('generates CSV, PDF, and restores JSON/ZIP backup accurately', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db1 = AppDatabase(NativeDatabase.memory());
    final repo1 = AttendanceRepository(db1);

    final parsed =
        MarkdownTimetableParser.parse(MarkdownTimetableParser.sampleTemplate);
    final semId = await repo1.createSemesterFromParsed(parsed: parsed);
    final mon = LocalDate(2027, 1, 4);
    final sessions = await repo1.resolveDateSnapshot(
      semesterId: semId,
      date: mon,
    );
    await repo1.markSession(
      semesterId: semId,
      session: sessions.first,
      newStatus: AttendanceStatus.present,
    );

    final csv = await ExportBackupService.generateCsvReport(
      repo: repo1,
      semesterId: semId,
    );
    expect(csv, contains('MA201'));
    expect(csv, contains('Mathematics'));
    expect(csv, contains('present'));

    final pdfBytes = await ExportBackupService.generatePdfReport(
      repo: repo1,
      semesterId: semId,
    );
    expect(pdfBytes.length, greaterThan(500));
    expect(utf8.decode(pdfBytes.sublist(0, 4)), '%PDF');

    // Create ZIP bytes in memory from exported JSON and restore into fresh DB.
    final payload = await ExportBackupService.exportDatabaseJson(db1);
    final archive = Archive();
    final jsonBytes = utf8.encode(jsonEncode(payload));
    archive.addFile(ArchiveFile('backup.json', jsonBytes.length, jsonBytes));
    final zipBytes = Uint8List.fromList(ZipEncoder().encode(archive)!);

    await db1.close();

    final db2 = AppDatabase(NativeDatabase.memory());
    await ExportBackupService.restoreFromBytes(db2, zipBytes);
    final repo2 = AttendanceRepository(db2);
    final restoredSems = await db2.select(db2.semesters).get();
    expect(restoredSems.length, 1);
    expect(restoredSems.first.name, 'S4');

    final restoredDay = await repo2.resolveDateSnapshot(
      semesterId: restoredSems.first.id,
      date: mon,
    );
    expect(restoredDay.first.status, AttendanceStatus.present);
    await db2.close();
  });
}
