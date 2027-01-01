import 'package:attend_flow/data/db/app_database.dart';
import 'package:attend_flow/data/repositories/attendance_repository.dart';
import 'package:attend_flow/domain/models/enums.dart';
import 'package:attend_flow/domain/models/schedule_models.dart';
import 'package:attend_flow/domain/parsers/markdown_timetable_parser.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AttendanceRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = AttendanceRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('imports sample Markdown timetable, marks sessions, and supports undo',
      () async {
    final parsed =
        MarkdownTimetableParser.parse(MarkdownTimetableParser.sampleTemplate);
    expect(parsed.hasErrors, isFalse);

    final semId = await repo.createSemesterFromParsed(parsed: parsed);
    final monDate = LocalDate(2027, 1, 4);

    final daySessions = await repo.resolveDateSnapshot(
      semesterId: semId,
      date: monDate,
    );
    expect(daySessions.length, 2);

    // Mark first session Present, second Absent.
    final mark1 = await repo.markSession(
      semesterId: semId,
      session: daySessions[0],
      newStatus: AttendanceStatus.present,
    );
    await repo.markSession(
      semesterId: semId,
      session: daySessions[1],
      newStatus: AttendanceStatus.absent,
    );

    var summaries = await repo.computeSemesterSummaries(
      semesterId: semId,
      asOfDate: LocalDate(2027, 1, 5),
    );
    expect(summaries.length, 2);
    expect(summaries[0].headroom.percentage, 100.0);
    expect(summaries[1].headroom.percentage, 0.0);
    expect(summaries[1].headroom.mustAttendSessions, 4);

    // Undo the first mark.
    await repo.revertMark(
      sessionId: mark1.sessionId,
      previousStatus: mark1.previousStatus,
      deleteIfCreated: mark1.wasCreated,
    );
    final afterUndo = await repo.resolveDateSnapshot(
      semesterId: semId,
      date: monDate,
    );
    expect(afterUndo[0].status, AttendanceStatus.pending);
    expect(afterUndo[1].status, AttendanceStatus.absent);
  });

  test('supports extra classes, substitutions, reschedules, and holidays',
      () async {
    final parsed =
        MarkdownTimetableParser.parse(MarkdownTimetableParser.sampleTemplate);
    final semId = await repo.createSemesterFromParsed(parsed: parsed);

    final mon = LocalDate(2027, 1, 4);
    final tue = LocalDate(2027, 1, 5);
    final initialMon = await repo.resolveDateSnapshot(
      semesterId: semId,
      date: mon,
    );

    // Substitute slot 0 (MA201 -> CS202L).
    await repo.substituteSession(
      semesterId: semId,
      session: initialMon[0],
      newSubjectId: initialMon[1].subjectId,
      roomOverride: 'Lab 2',
    );

    // Reschedule slot 1 (CS202L) to Tuesday.
    await repo.rescheduleSession(
      semesterId: semId,
      session: initialMon[1],
      targetDate: tue,
      targetStartMinutes: 600,
      targetEndMinutes: 720,
      targetRoom: 'Lab 3',
    );

    // Add extra class on Tuesday.
    await repo.addExtraClass(
      semesterId: semId,
      date: tue,
      subjectId: initialMon[0].subjectId,
      startMinutes: 540,
      endMinutes: 600,
      room: 'R10',
      status: AttendanceStatus.present,
    );

    final resolvedMon = await repo.resolveDateSnapshot(
      semesterId: semId,
      date: mon,
    );
    expect(resolvedMon.length, 1);
    expect(resolvedMon.first.sessionKind, SessionKind.substituted);
    expect(resolvedMon.first.room, 'Lab 2');

    final resolvedTue = await repo.resolveDateSnapshot(
      semesterId: semId,
      date: tue,
    );
    expect(resolvedTue.length, 2);
    expect(resolvedTue[0].sessionKind, SessionKind.extra);
    expect(resolvedTue[1].sessionKind, SessionKind.rescheduled);
  });
}
