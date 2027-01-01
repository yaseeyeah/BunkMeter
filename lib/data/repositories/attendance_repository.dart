import 'package:drift/drift.dart';

import '../../domain/calculations/grades_calculator.dart';
import '../../domain/calculations/projection_engine.dart';
import '../../domain/calculations/schedule_resolver.dart';
import '../../domain/models/attendance_policy.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../../domain/parsers/markdown_timetable_parser.dart';
import '../db/app_database.dart' hide GradeScaleEntry;

const List<int> kSubjectColorPalette = [
  0xFF1E88E5, // Blue
  0xFF00897B, // Teal
  0xFF8E24AA, // Purple
  0xFFF4511E, // Deep Orange
  0xFF3949AB, // Indigo
  0xFF43A047, // Green
  0xFFD81B60, // Pink
  0xFF039BE5, // Light Blue
  0xFF6D4C41, // Brown
  0xFF546E7A, // Blue Grey
];

/// Data access and domain-mapping repository backed by Drift SQLite.
class AttendanceRepository {
  AttendanceRepository(this.db);

  final AppDatabase db;

  // --- Mappers ---

  static SemesterConfig toSemesterConfig(Semester row) {
    return SemesterConfig(
      id: row.id,
      name: row.name,
      startDate: LocalDate.parse(row.startDate),
      endDate: LocalDate.parse(row.endDate),
      defaultMinBps: row.defaultMinBps,
      workingDaysMask: row.workingDaysMask,
    );
  }

  static SubjectConfig toSubjectConfig(Subject row) {
    return SubjectConfig(
      id: row.id,
      code: row.code,
      name: row.name,
      type: SubjectType.fromString(row.type),
      faculty: row.faculty,
      minBpsOverride: row.minBpsOverride,
      sessionUnits: row.sessionUnits,
      priorAttendedHalfUnits: row.priorAttendedHalfUnits,
      priorHeldHalfUnits: row.priorHeldHalfUnits,
      credits: row.credits,
    );
  }

  static TimetableSlotConfig toSlotConfig(TimetableSlot row) {
    return TimetableSlotConfig(
      id: row.id,
      subjectId: row.subjectId,
      dayOfWeek: row.dayOfWeek,
      startMinutes: row.startMinutes,
      endMinutes: row.endMinutes,
      room: row.room,
      isActive: row.isActive,
    );
  }

  static SessionRecord toSessionRecord(ClassSession row) {
    return SessionRecord(
      id: row.id,
      date: LocalDate.parse(row.date),
      timetableSlotId: row.timetableSlotId,
      subjectId: row.subjectId,
      originalSubjectId: row.originalSubjectId,
      startMinutes: row.startMinutes,
      endMinutes: row.endMinutes,
      room: row.room,
      unitsOverride: row.unitsOverride,
      sessionKind: SessionKind.values.firstWhere(
        (e) => e.name == row.sessionKind,
        orElse: () => SessionKind.regular,
      ),
      rescheduledFromDate: row.rescheduledFromDate == null
          ? null
          : LocalDate.tryParse(row.rescheduledFromDate!),
      rescheduledFromSlotId: row.rescheduledFromSlotId,
      status: AttendanceStatus.values.firstWhere(
        (e) => e.name == row.status,
        orElse: () => AttendanceStatus.pending,
      ),
      note: row.note,
      leaveLogId: row.leaveLogId,
    );
  }

  static AttendancePolicy toAttendancePolicy(AppSettingsTableData settings) {
    return AttendancePolicy(
      latePolicy: LatePolicy.values.firstWhere(
        (e) => e.name == settings.latePolicy,
        orElse: () => LatePolicy.present,
      ),
      dutyLeavePolicy: ExcusedLeavePolicy.values.firstWhere(
        (e) => e.name == settings.dutyLeavePolicy,
        orElse: () => ExcusedLeavePolicy.present,
      ),
      medicalLeavePolicy: ExcusedLeavePolicy.values.firstWhere(
        (e) => e.name == settings.medicalLeavePolicy,
        orElse: () => ExcusedLeavePolicy.excused,
      ),
    );
  }

  // --- Reactive Streams ---

  Stream<AppSettingsTableData> watchSettings() {
    return (db.select(db.appSettingsTable)..where((t) => t.id.equals(1)))
        .watchSingleOrNull()
        .asyncMap((row) async {
      if (row != null) return row;
      await db.into(db.appSettingsTable).insert(
            const AppSettingsTableCompanion(id: Value(1)),
            mode: InsertMode.insertOrIgnore,
          );
      return (db.select(db.appSettingsTable)..where((t) => t.id.equals(1)))
          .getSingle();
    });
  }

  Future<AppSettingsTableData> getSettings() async {
    final existing = await (db.select(db.appSettingsTable)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (existing != null) return existing;
    await db.into(db.appSettingsTable).insert(
          const AppSettingsTableCompanion(id: Value(1)),
          mode: InsertMode.insertOrIgnore,
        );
    return (db.select(db.appSettingsTable)..where((t) => t.id.equals(1)))
        .getSingle();
  }

  Stream<List<Semester>> watchSemesters() =>
      (db.select(db.semesters)..orderBy([(t) => OrderingTerm.desc(t.id)]))
          .watch();

  Stream<Semester?> watchActiveSemester() {
    return watchSettings().asyncExpand((settings) {
      if (settings.activeSemesterId != null) {
        return (db.select(db.semesters)
              ..where((s) => s.id.equals(settings.activeSemesterId!)))
            .watchSingleOrNull();
      }
      return (db.select(db.semesters)
            ..where((s) => s.isActive.equals(true))
            ..limit(1))
          .watchSingleOrNull();
    });
  }

  Stream<List<Subject>> watchSubjects(int semesterId) {
    return (db.select(db.subjects)
          ..where((s) => s.semesterId.equals(semesterId))
          ..orderBy([
            (s) => OrderingTerm.asc(s.sortOrder),
            (s) => OrderingTerm.asc(s.code),
          ]))
        .watch();
  }

  Stream<List<TimetableSlot>> watchSlots(int semesterId) {
    return (db.select(db.timetableSlots)
          ..where((t) => t.semesterId.equals(semesterId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.dayOfWeek),
            (t) => OrderingTerm.asc(t.startMinutes),
          ]))
        .watch();
  }

  Stream<List<Holiday>> watchHolidays(int semesterId) {
    return (db.select(db.holidays)
          ..where((h) => h.semesterId.equals(semesterId))
          ..orderBy([(h) => OrderingTerm.asc(h.date)]))
        .watch();
  }

  Stream<List<ClassSession>> watchSessions(int semesterId) {
    return (db.select(db.classSessions)
          ..where((c) => c.semesterId.equals(semesterId))
          ..orderBy([
            (c) => OrderingTerm.asc(c.date),
            (c) => OrderingTerm.asc(c.startMinutes),
          ]))
        .watch();
  }

  Stream<List<LeaveLog>> watchLeaveLogs(int semesterId) {
    return (db.select(db.leaveLogs)
          ..where((l) => l.semesterId.equals(semesterId))
          ..orderBy([(l) => OrderingTerm.desc(l.createdAt)]))
        .watch();
  }

  Stream<List<PlannerItem>> watchPlannerItems(int semesterId) {
    return (db.select(db.plannerItems)
          ..where((p) => p.semesterId.equals(semesterId))
          ..orderBy([(p) => OrderingTerm.asc(p.dueAt)]))
        .watch();
  }

  Stream<List<InternalMark>> watchInternalMarks(int subjectId) {
    return (db.select(db.internalMarks)
          ..where((m) => m.subjectId.equals(subjectId))
          ..orderBy([(m) => OrderingTerm.asc(m.recordedAt)]))
        .watch();
  }

  Stream<List<GradeScaleEntryRowData>> watchDefaultGradeScaleEntries() async* {
    final scale = await (db.select(db.gradeScales)
          ..where((s) => s.isDefault.equals(true))
          ..limit(1))
        .getSingleOrNull();
    if (scale == null) {
      yield [];
      return;
    }
    yield* (db.select(db.gradeScaleEntries)
          ..where((e) => e.scaleId.equals(scale.id))
          ..orderBy([(e) => OrderingTerm.asc(e.sortOrder)]))
        .map(
          (row) => GradeScaleEntryRowData(
            id: row.id,
            scaleId: row.scaleId,
            letter: row.letter,
            minScore: row.minScore,
            gradePoint: row.gradePoint,
            sortOrder: row.sortOrder,
          ),
        )
        .watch();
  }

  Stream<List<SubjectGrade>> watchSubjectGrades(int semesterId) {
    return (db.select(db.subjectGrades)
          ..where((g) => g.semesterId.equals(semesterId))
          ..orderBy([(g) => OrderingTerm.asc(g.id)]))
        .watch();
  }

  Stream<List<PastSemester>> watchPastSemesters() {
    return (db.select(db.pastSemesters)..orderBy([(p) => OrderingTerm.asc(p.id)]))
        .watch();
  }

  // --- Imports & Setup ---

  /// Creates or replaces a semester from a parsed Markdown timetable.
  Future<int> createSemesterFromParsed({
    required ParsedTimetable parsed,
    Map<String, ({int priorAttendedHalf, int priorHeldHalf})>? priorByCode,
    List<({LocalDate date, String label})> holidays = const [],
    int? workingDaysMaskOverride,
  }) async {
    return db.transaction(() async {
      await (db.update(db.semesters)..where((s) => s.isActive.equals(true)))
          .write(const SemestersCompanion(isActive: Value(false)));

      final start = parsed.startDate ?? LocalDate.fromDateTime(DateTime.now());
      final end = parsed.endDate ?? start.addDays(120);

      final semesterId = await db.into(db.semesters).insert(
            SemestersCompanion.insert(
              name: parsed.semesterName.isEmpty ? 'Current' : parsed.semesterName,
              startDate: start.toIso(),
              endDate: end.toIso(),
              defaultMinBps: Value(parsed.defaultMinBps),
              workingDaysMask: Value(
                workingDaysMaskOverride ?? parsed.workingDaysMask,
              ),
              isActive: const Value(true),
            ),
          );

      final subjectIdByCode = <String, int>{};
      for (var i = 0; i < parsed.subjects.length; i++) {
        final subj = parsed.subjects[i];
        final prior = priorByCode?[subj.code];
        final color = kSubjectColorPalette[i % kSubjectColorPalette.length];
        final minOverride =
            subj.minBps == parsed.defaultMinBps ? null : subj.minBps;
        final id = await db.into(db.subjects).insert(
              SubjectsCompanion.insert(
                semesterId: semesterId,
                code: subj.code,
                name: subj.name,
                type: Value(subj.type.name),
                faculty: Value(subj.faculty),
                colorValue: Value(color),
                minBpsOverride: Value(minOverride),
                sessionUnits: Value(subj.sessionUnits),
                priorAttendedHalfUnits: Value(prior?.priorAttendedHalf ?? 0),
                priorHeldHalfUnits: Value(prior?.priorHeldHalf ?? 0),
                sortOrder: Value(i),
              ),
            );
        subjectIdByCode[subj.code.toUpperCase()] = id;
      }

      for (final slot in parsed.slots) {
        final subjId = subjectIdByCode[slot.subjectCode.toUpperCase()];
        if (subjId == null) continue;
        await db.into(db.timetableSlots).insert(
              TimetableSlotsCompanion.insert(
                semesterId: semesterId,
                subjectId: subjId,
                dayOfWeek: slot.dayOfWeek,
                startMinutes: slot.startMinutes,
                endMinutes: slot.endMinutes,
                room: Value(slot.room),
              ),
            );
      }

      for (final h in holidays) {
        await db.into(db.holidays).insert(
              HolidaysCompanion.insert(
                semesterId: semesterId,
                date: h.date.toIso(),
                label: h.label,
              ),
            );
      }

      await (db.update(db.appSettingsTable)..where((t) => t.id.equals(1))).write(
        AppSettingsTableCompanion(
          activeSemesterId: Value(semesterId),
          onboardingCompleted: const Value(true),
        ),
      );

      return semesterId;
    });
  }

  /// Creates an empty manual semester during onboarding.
  Future<int> createEmptySemester({
    required String name,
    required LocalDate startDate,
    required LocalDate endDate,
    required int defaultMinBps,
    required int workingDaysMask,
  }) async {
    return db.transaction(() async {
      await (db.update(db.semesters)..where((s) => s.isActive.equals(true)))
          .write(const SemestersCompanion(isActive: Value(false)));

      final semesterId = await db.into(db.semesters).insert(
            SemestersCompanion.insert(
              name: name,
              startDate: startDate.toIso(),
              endDate: endDate.toIso(),
              defaultMinBps: Value(defaultMinBps),
              workingDaysMask: Value(workingDaysMask),
              isActive: const Value(true),
            ),
          );

      await (db.update(db.appSettingsTable)..where((t) => t.id.equals(1))).write(
        AppSettingsTableCompanion(
          activeSemesterId: Value(semesterId),
          onboardingCompleted: const Value(true),
        ),
      );
      return semesterId;
    });
  }

  Future<void> updateSemester({
    required int semesterId,
    required String name,
    required LocalDate startDate,
    required LocalDate endDate,
    required int defaultMinBps,
    required int workingDaysMask,
  }) async {
    await (db.update(db.semesters)..where((s) => s.id.equals(semesterId))).write(
      SemestersCompanion(
        name: Value(name),
        startDate: Value(startDate.toIso()),
        endDate: Value(endDate.toIso()),
        defaultMinBps: Value(defaultMinBps),
        workingDaysMask: Value(workingDaysMask),
      ),
    );
  }

  // --- Attendance Marking & Overrides ---

  /// Marks or updates a resolved session and returns the previous status for undo.
  Future<({int sessionId, AttendanceStatus previousStatus, bool wasCreated})>
      markSession({
    required int semesterId,
    required ResolvedSession session,
    required AttendanceStatus newStatus,
  }) async {
    if (session.sessionId != null) {
      final existing = await (db.select(db.classSessions)
            ..where((c) => c.id.equals(session.sessionId!)))
          .getSingleOrNull();
      final prev = existing == null
          ? session.status
          : AttendanceStatus.values.firstWhere(
              (e) => e.name == existing.status,
              orElse: () => AttendanceStatus.pending,
            );
      await (db.update(db.classSessions)
            ..where((c) => c.id.equals(session.sessionId!)))
          .write(
        ClassSessionsCompanion(
          status: Value(newStatus.name),
          markedAt: Value(DateTime.now()),
        ),
      );
      return (
        sessionId: session.sessionId!,
        previousStatus: prev,
        wasCreated: false,
      );
    }

    // Check if a record for this (date, timetableSlotId) already exists.
    if (session.timetableSlotId != null) {
      final existing = await (db.select(db.classSessions)
            ..where(
              (c) =>
                  c.semesterId.equals(semesterId) &
                  c.date.equals(session.date.toIso()) &
                  c.timetableSlotId.equals(session.timetableSlotId!),
            ))
          .getSingleOrNull();
      if (existing != null) {
        final prev = AttendanceStatus.values.firstWhere(
          (e) => e.name == existing.status,
          orElse: () => AttendanceStatus.pending,
        );
        await (db.update(db.classSessions)
              ..where((c) => c.id.equals(existing.id)))
            .write(
          ClassSessionsCompanion(
            status: Value(newStatus.name),
            markedAt: Value(DateTime.now()),
          ),
        );
        return (
          sessionId: existing.id,
          previousStatus: prev,
          wasCreated: false,
        );
      }
    }

    final id = await db.into(db.classSessions).insert(
          ClassSessionsCompanion.insert(
            semesterId: semesterId,
            date: session.date.toIso(),
            timetableSlotId: Value(session.timetableSlotId),
            subjectId: session.subjectId,
            originalSubjectId: Value(session.originalSubjectId),
            startMinutes: session.startMinutes,
            endMinutes: session.endMinutes,
            room: Value(session.room),
            sessionKind: Value(session.sessionKind.name),
            status: Value(newStatus.name),
            markedAt: Value(DateTime.now()),
          ),
        );
    return (
      sessionId: id,
      previousStatus: AttendanceStatus.pending,
      wasCreated: true,
    );
  }

  /// Marks by slot ID & date directly (used by notification actions / widget).
  Future<void> markSlotByDate({
    required int semesterId,
    required LocalDate date,
    required int timetableSlotId,
    required AttendanceStatus status,
  }) async {
    final slot = await (db.select(db.timetableSlots)
          ..where((t) => t.id.equals(timetableSlotId)))
        .getSingleOrNull();
    if (slot == null) return;

    final existing = await (db.select(db.classSessions)
          ..where(
            (c) =>
                c.semesterId.equals(semesterId) &
                c.date.equals(date.toIso()) &
                c.timetableSlotId.equals(timetableSlotId),
          ))
        .getSingleOrNull();

    if (existing != null) {
      await (db.update(db.classSessions)
            ..where((c) => c.id.equals(existing.id)))
          .write(
        ClassSessionsCompanion(
          status: Value(status.name),
          markedAt: Value(DateTime.now()),
        ),
      );
      return;
    }

    await db.into(db.classSessions).insert(
          ClassSessionsCompanion.insert(
            semesterId: semesterId,
            date: date.toIso(),
            timetableSlotId: Value(timetableSlotId),
            subjectId: slot.subjectId,
            startMinutes: slot.startMinutes,
            endMinutes: slot.endMinutes,
            room: Value(slot.room),
            sessionKind: Value(SessionKind.regular.name),
            status: Value(status.name),
            markedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<void> revertMark({
    required int sessionId,
    required AttendanceStatus previousStatus,
    required bool deleteIfCreated,
  }) async {
    if (deleteIfCreated && previousStatus == AttendanceStatus.pending) {
      final row = await (db.select(db.classSessions)
            ..where((c) => c.id.equals(sessionId)))
          .getSingleOrNull();
      if (row != null &&
          row.sessionKind == SessionKind.regular.name &&
          (row.note == null || row.note!.isEmpty)) {
        await (db.delete(db.classSessions)..where((c) => c.id.equals(sessionId)))
            .go();
        return;
      }
    }
    await (db.update(db.classSessions)..where((c) => c.id.equals(sessionId)))
        .write(
      ClassSessionsCompanion(
        status: Value(previousStatus.name),
      ),
    );
  }

  Future<void> markWholeDay({
    required int semesterId,
    required List<ResolvedSession> sessions,
    required AttendanceStatus status,
  }) async {
    await db.transaction(() async {
      for (final s in sessions) {
        await markSession(
          semesterId: semesterId,
          session: s,
          newStatus: status,
        );
      }
    });
  }

  Future<int> addExtraClass({
    required int semesterId,
    required LocalDate date,
    required int subjectId,
    required int startMinutes,
    required int endMinutes,
    required String room,
    int? unitsOverride,
    AttendanceStatus status = AttendanceStatus.pending,
    String? note,
  }) {
    return db.into(db.classSessions).insert(
          ClassSessionsCompanion.insert(
            semesterId: semesterId,
            date: date.toIso(),
            subjectId: subjectId,
            startMinutes: startMinutes,
            endMinutes: endMinutes,
            room: Value(room),
            unitsOverride: Value(unitsOverride),
            sessionKind: Value(SessionKind.extra.name),
            status: Value(status.name),
            note: Value(note),
            markedAt: Value(status.isMarked ? DateTime.now() : null),
          ),
        );
  }

  Future<void> substituteSession({
    required int semesterId,
    required ResolvedSession session,
    required int newSubjectId,
    String? roomOverride,
  }) async {
    if (session.sessionId != null) {
      await (db.update(db.classSessions)
            ..where((c) => c.id.equals(session.sessionId!)))
          .write(
        ClassSessionsCompanion(
          originalSubjectId: Value(session.originalSubjectId ?? session.subjectId),
          subjectId: Value(newSubjectId),
          room: Value(roomOverride ?? session.room),
          sessionKind: Value(SessionKind.substituted.name),
        ),
      );
      return;
    }

    await db.into(db.classSessions).insert(
          ClassSessionsCompanion.insert(
            semesterId: semesterId,
            date: session.date.toIso(),
            timetableSlotId: Value(session.timetableSlotId),
            subjectId: newSubjectId,
            originalSubjectId: Value(session.subjectId),
            startMinutes: session.startMinutes,
            endMinutes: session.endMinutes,
            room: Value(roomOverride ?? session.room),
            sessionKind: Value(SessionKind.substituted.name),
            status: Value(session.status.name),
          ),
        );
  }

  Future<void> rescheduleSession({
    required int semesterId,
    required ResolvedSession session,
    required LocalDate targetDate,
    required int targetStartMinutes,
    required int targetEndMinutes,
    required String targetRoom,
  }) async {
    await db.transaction(() async {
      // Remove any regular persisted placeholder if not yet rescheduled.
      if (session.sessionId != null &&
          session.sessionKind == SessionKind.rescheduled) {
        await (db.update(db.classSessions)
              ..where((c) => c.id.equals(session.sessionId!)))
            .write(
          ClassSessionsCompanion(
            date: Value(targetDate.toIso()),
            startMinutes: Value(targetStartMinutes),
            endMinutes: Value(targetEndMinutes),
            room: Value(targetRoom),
          ),
        );
        return;
      }

      if (session.sessionId != null) {
        await (db.delete(db.classSessions)
              ..where((c) => c.id.equals(session.sessionId!)))
            .go();
      }

      await db.into(db.classSessions).insert(
            ClassSessionsCompanion.insert(
              semesterId: semesterId,
              date: targetDate.toIso(),
              timetableSlotId: Value(session.timetableSlotId),
              subjectId: session.subjectId,
              originalSubjectId: Value(session.originalSubjectId),
              startMinutes: targetStartMinutes,
              endMinutes: targetEndMinutes,
              room: Value(targetRoom),
              sessionKind: Value(SessionKind.rescheduled.name),
              rescheduledFromDate: Value(session.date.toIso()),
              rescheduledFromSlotId: Value(session.timetableSlotId),
              status: Value(session.status.name),
              note: Value(session.note),
            ),
          );
    });
  }

  Future<void> updateSessionNote({
    required int semesterId,
    required ResolvedSession session,
    required String? note,
  }) async {
    final cleaned = note?.trim();
    final finalNote = (cleaned == null || cleaned.isEmpty) ? null : cleaned;

    if (session.sessionId != null) {
      await (db.update(db.classSessions)
            ..where((c) => c.id.equals(session.sessionId!)))
          .write(ClassSessionsCompanion(note: Value(finalNote)));
      return;
    }

    await db.into(db.classSessions).insert(
          ClassSessionsCompanion.insert(
            semesterId: semesterId,
            date: session.date.toIso(),
            timetableSlotId: Value(session.timetableSlotId),
            subjectId: session.subjectId,
            startMinutes: session.startMinutes,
            endMinutes: session.endMinutes,
            room: Value(session.room),
            sessionKind: Value(session.sessionKind.name),
            status: Value(session.status.name),
            note: Value(finalNote),
          ),
        );
  }

  // --- Subjects & Timetable CRUD ---

  Future<int> addSubject({
    required int semesterId,
    required String code,
    required String name,
    required SubjectType type,
    required String faculty,
    int colorValue = 0xFF1E88E5,
    int? minBpsOverride,
    int sessionUnits = 1,
    int priorAttendedHalfUnits = 0,
    int priorHeldHalfUnits = 0,
    double credits = 3.0,
  }) {
    return db.into(db.subjects).insert(
          SubjectsCompanion.insert(
            semesterId: semesterId,
            code: code.trim(),
            name: name.trim(),
            type: Value(type.name),
            faculty: Value(faculty.trim()),
            colorValue: Value(colorValue),
            minBpsOverride: Value(minBpsOverride),
            sessionUnits: Value(sessionUnits),
            priorAttendedHalfUnits: Value(priorAttendedHalfUnits),
            priorHeldHalfUnits: Value(priorHeldHalfUnits),
            credits: Value(credits),
          ),
        );
  }

  Future<void> updateSubject({
    required int subjectId,
    required String code,
    required String name,
    required SubjectType type,
    required String faculty,
    required int colorValue,
    int? minBpsOverride,
    required int sessionUnits,
    required int priorAttendedHalfUnits,
    required int priorHeldHalfUnits,
    required double credits,
  }) async {
    await (db.update(db.subjects)..where((s) => s.id.equals(subjectId))).write(
      SubjectsCompanion(
        code: Value(code.trim()),
        name: Value(name.trim()),
        type: Value(type.name),
        faculty: Value(faculty.trim()),
        colorValue: Value(colorValue),
        minBpsOverride: Value(minBpsOverride),
        sessionUnits: Value(sessionUnits),
        priorAttendedHalfUnits: Value(priorAttendedHalfUnits),
        priorHeldHalfUnits: Value(priorHeldHalfUnits),
        credits: Value(credits),
      ),
    );
  }

  Future<void> deleteSubject(int subjectId) async {
    await (db.delete(db.subjects)..where((s) => s.id.equals(subjectId))).go();
  }

  Future<int> addTimetableSlot({
    required int semesterId,
    required int subjectId,
    required int dayOfWeek,
    required int startMinutes,
    required int endMinutes,
    required String room,
  }) {
    return db.into(db.timetableSlots).insert(
          TimetableSlotsCompanion.insert(
            semesterId: semesterId,
            subjectId: subjectId,
            dayOfWeek: dayOfWeek,
            startMinutes: startMinutes,
            endMinutes: endMinutes,
            room: Value(room.trim()),
          ),
        );
  }

  Future<void> updateTimetableSlot({
    required int slotId,
    required int subjectId,
    required int dayOfWeek,
    required int startMinutes,
    required int endMinutes,
    required String room,
  }) async {
    await (db.update(db.timetableSlots)..where((t) => t.id.equals(slotId)))
        .write(
      TimetableSlotsCompanion(
        subjectId: Value(subjectId),
        dayOfWeek: Value(dayOfWeek),
        startMinutes: Value(startMinutes),
        endMinutes: Value(endMinutes),
        room: Value(room.trim()),
      ),
    );
  }

  Future<void> deleteTimetableSlot(int slotId) async {
    await (db.delete(db.timetableSlots)..where((t) => t.id.equals(slotId)))
        .go();
  }

  // --- Holidays ---

  Future<void> addHolidayRange({
    required int semesterId,
    required LocalDate start,
    required LocalDate end,
    required String label,
  }) async {
    await db.transaction(() async {
      var cursor = start;
      while (!cursor.isAfter(end)) {
        final iso = cursor.toIso();
        await (db.delete(db.holidays)
              ..where((h) => h.semesterId.equals(semesterId) & h.date.equals(iso)))
            .go();
        await db.into(db.holidays).insert(
              HolidaysCompanion.insert(
                semesterId: semesterId,
                date: iso,
                label: label.trim().isEmpty ? 'Holiday' : label.trim(),
              ),
            );
        cursor = cursor.addDays(1);
      }
    });
  }

  Future<void> deleteHoliday(int holidayId) async {
    await (db.delete(db.holidays)..where((h) => h.id.equals(holidayId))).go();
  }

  // --- Settings ---

  Future<void> updateSettings(AppSettingsTableCompanion companion) async {
    await (db.update(db.appSettingsTable)..where((t) => t.id.equals(1)))
        .write(companion);
  }

  // --- Leave Logs, Planner, Internals, Grades ---

  Future<int> addLeaveLog({
    required int semesterId,
    required String title,
    required LeaveType leaveType,
    required LocalDate startDate,
    required LocalDate endDate,
    required String reason,
    String? attachmentPath,
  }) {
    return db.into(db.leaveLogs).insert(
          LeaveLogsCompanion.insert(
            semesterId: semesterId,
            title: title.trim(),
            leaveType: Value(leaveType.name),
            startDate: startDate.toIso(),
            endDate: endDate.toIso(),
            reason: Value(reason.trim()),
            attachmentPath: Value(attachmentPath),
          ),
        );
  }

  Future<void> deleteLeaveLog(int id) async {
    await (db.delete(db.leaveLogs)..where((l) => l.id.equals(id))).go();
  }

  Future<int> addPlannerItem({
    required int semesterId,
    int? subjectId,
    required PlannerItemKind kind,
    required String title,
    required String description,
    required DateTime dueAt,
    DateTime? reminderAt,
  }) {
    return db.into(db.plannerItems).insert(
          PlannerItemsCompanion.insert(
            semesterId: semesterId,
            subjectId: Value(subjectId),
            kind: Value(kind.name),
            title: title.trim(),
            description: Value(description.trim()),
            dueAt: dueAt,
            reminderAt: Value(reminderAt),
          ),
        );
  }

  Future<void> togglePlannerItem(int id, bool completed) async {
    await (db.update(db.plannerItems)..where((p) => p.id.equals(id))).write(
      PlannerItemsCompanion(
        isCompleted: Value(completed),
        completedAt: Value(completed ? DateTime.now() : null),
      ),
    );
  }

  Future<void> deletePlannerItem(int id) async {
    await (db.delete(db.plannerItems)..where((p) => p.id.equals(id))).go();
  }

  Future<int> addInternalMark({
    required int subjectId,
    required String title,
    required double obtainedMarks,
    required double maxMarks,
    required double weightPercent,
  }) {
    return db.into(db.internalMarks).insert(
          InternalMarksCompanion.insert(
            subjectId: subjectId,
            title: title.trim(),
            obtainedMarks: obtainedMarks,
            maxMarks: maxMarks,
            weightPercent: weightPercent,
          ),
        );
  }

  Future<void> deleteInternalMark(int id) async {
    await (db.delete(db.internalMarks)..where((m) => m.id.equals(id))).go();
  }

  Future<void> saveGradeScaleEntries(List<GradeScaleEntry> entries) async {
    await db.transaction(() async {
      var scale = await (db.select(db.gradeScales)
            ..where((s) => s.isDefault.equals(true))
            ..limit(1))
          .getSingleOrNull();
      final scaleId = scale?.id ??
          await db.into(db.gradeScales).insert(
                const GradeScalesCompanion(
                  name: Value('Custom Scale'),
                  isDefault: Value(true),
                ),
              );
      await (db.delete(db.gradeScaleEntries)
            ..where((e) => e.scaleId.equals(scaleId)))
          .go();
      for (var i = 0; i < entries.length; i++) {
        final e = entries[i];
        await db.into(db.gradeScaleEntries).insert(
              GradeScaleEntriesCompanion.insert(
                scaleId: scaleId,
                letter: e.letter.trim(),
                minScore: e.minScore,
                gradePoint: e.gradePoint,
                sortOrder: Value(i),
              ),
            );
      }
    });
  }

  Future<int> addSubjectGrade({
    required int semesterId,
    int? subjectId,
    required String subjectName,
    required double credits,
    required String gradeLetter,
    required double gradePoint,
  }) {
    return db.into(db.subjectGrades).insert(
          SubjectGradesCompanion.insert(
            semesterId: semesterId,
            subjectId: Value(subjectId),
            subjectName: subjectName.trim(),
            credits: credits,
            gradeLetter: gradeLetter,
            gradePoint: gradePoint,
          ),
        );
  }

  Future<void> deleteSubjectGrade(int id) async {
    await (db.delete(db.subjectGrades)..where((g) => g.id.equals(id))).go();
  }

  Future<int> addPastSemester({
    required String name,
    required double credits,
    required double sgpa,
  }) {
    return db.into(db.pastSemesters).insert(
          PastSemestersCompanion.insert(
            name: name.trim(),
            credits: credits,
            sgpa: sgpa,
          ),
        );
  }

  Future<void> deletePastSemester(int id) async {
    await (db.delete(db.pastSemesters)..where((p) => p.id.equals(id))).go();
  }

  // --- Non-reactive Snapshot Helpers (for notifications, reports, widget) ---

  Future<List<SubjectAttendanceSummary>> computeSemesterSummaries({
    required int semesterId,
    required LocalDate asOfDate,
  }) async {
    final semRow = await (db.select(db.semesters)
          ..where((s) => s.id.equals(semesterId)))
        .getSingleOrNull();
    if (semRow == null) return [];

    final subjectRows = await (db.select(db.subjects)
          ..where((s) => s.semesterId.equals(semesterId))
          ..orderBy([(s) => OrderingTerm.asc(s.sortOrder)]))
        .get();
    final slotRows = await (db.select(db.timetableSlots)
          ..where((t) => t.semesterId.equals(semesterId)))
        .get();
    final holidayRows = await (db.select(db.holidays)
          ..where((h) => h.semesterId.equals(semesterId)))
        .get();
    final sessionRows = await (db.select(db.classSessions)
          ..where((c) => c.semesterId.equals(semesterId)))
        .get();
    final settings = await getSettings();

    final holidaysMap = {
      for (final h in holidayRows) LocalDate.parse(h.date): h.label,
    };

    return ProjectionEngine.summarizeSemester(
      semester: toSemesterConfig(semRow),
      subjects: subjectRows.map(toSubjectConfig).toList(),
      slots: slotRows.map(toSlotConfig).toList(),
      holidaysByDate: holidaysMap,
      persistedSessions: sessionRows.map(toSessionRecord).toList(),
      policy: toAttendancePolicy(settings),
      asOfDate: asOfDate,
    );
  }

  Future<List<ResolvedSession>> resolveDateSnapshot({
    required int semesterId,
    required LocalDate date,
  }) async {
    final semRow = await (db.select(db.semesters)
          ..where((s) => s.id.equals(semesterId)))
        .getSingleOrNull();
    if (semRow == null) return [];

    final subjectRows = await (db.select(db.subjects)
          ..where((s) => s.semesterId.equals(semesterId)))
        .get();
    final slotRows = await (db.select(db.timetableSlots)
          ..where((t) => t.semesterId.equals(semesterId)))
        .get();
    final holidayRows = await (db.select(db.holidays)
          ..where((h) => h.semesterId.equals(semesterId)))
        .get();
    final sessionRows = await (db.select(db.classSessions)
          ..where((c) => c.semesterId.equals(semesterId)))
        .get();

    return ScheduleResolver.resolveDay(
      date: date,
      semester: toSemesterConfig(semRow),
      subjectsById: {
        for (final s in subjectRows) s.id: toSubjectConfig(s),
      },
      slots: slotRows.map(toSlotConfig).toList(),
      holidaysByDate: {
        for (final h in holidayRows) LocalDate.parse(h.date): h.label,
      },
      persistedSessions: sessionRows.map(toSessionRecord).toList(),
    );
  }
}

class GradeScaleEntryRowData {
  const GradeScaleEntryRowData({
    required this.id,
    required this.scaleId,
    required this.letter,
    required this.minScore,
    required this.gradePoint,
    required this.sortOrder,
  });

  final int id;
  final int scaleId;
  final String letter;
  final double minScore;
  final double gradePoint;
  final int sortOrder;
}
