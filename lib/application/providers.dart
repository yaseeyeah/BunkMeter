import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/calculations/grades_calculator.dart';
import '../../domain/calculations/projection_engine.dart';
import '../../domain/calculations/schedule_resolver.dart';
import '../../domain/models/schedule_models.dart';
import '../data/db/app_database.dart' hide GradeScaleEntry;
import '../data/repositories/attendance_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final repositoryProvider = Provider<AttendanceRepository>((ref) {
  return AttendanceRepository(ref.watch(databaseProvider));
});

final settingsProvider = StreamProvider<AppSettingsTableData>((ref) {
  return ref.watch(repositoryProvider).watchSettings();
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(settingsProvider).valueOrNull;
  return switch (settings?.themeMode) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
});

final activeSemesterProvider = StreamProvider<Semester?>((ref) {
  return ref.watch(repositoryProvider).watchActiveSemester();
});

final subjectsProvider = StreamProvider<List<Subject>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchSubjects(sem.id);
});

final slotsProvider = StreamProvider<List<TimetableSlot>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchSlots(sem.id);
});

final holidaysProvider = StreamProvider<List<Holiday>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchHolidays(sem.id);
});

final sessionsProvider = StreamProvider<List<ClassSession>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchSessions(sem.id);
});

final leaveLogsProvider = StreamProvider<List<LeaveLog>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchLeaveLogs(sem.id);
});

final plannerItemsProvider = StreamProvider<List<PlannerItem>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchPlannerItems(sem.id);
});

final internalMarksProvider =
    StreamProvider.family<List<InternalMark>, int>((ref, subjectId) {
  return ref.watch(repositoryProvider).watchInternalMarks(subjectId);
});

final gradeScaleProvider = StreamProvider<List<GradeScaleEntry>>((ref) {
  return ref
      .watch(repositoryProvider)
      .watchDefaultGradeScaleEntries()
      .map(
        (rows) => rows
            .map(
              (r) => GradeScaleEntry(
                letter: r.letter,
                minScore: r.minScore,
                gradePoint: r.gradePoint,
              ),
            )
            .toList(),
      );
});

final subjectGradesProvider = StreamProvider<List<SubjectGrade>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return Stream.value(const []);
  return ref.watch(repositoryProvider).watchSubjectGrades(sem.id);
});

final pastSemestersProvider = StreamProvider<List<PastSemester>>((ref) {
  return ref.watch(repositoryProvider).watchPastSemesters();
});

/// Currently selected date for the Today screen.
final selectedDateProvider = StateProvider<LocalDate>((ref) {
  return LocalDate.fromDateTime(DateTime.now());
});

/// Reactive summaries + projections for every subject in the active semester.
final semesterSummariesProvider = Provider<List<SubjectAttendanceSummary>>((ref) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  final settings = ref.watch(settingsProvider).valueOrNull;
  if (sem == null || settings == null) return const [];

  final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
  final slots = ref.watch(slotsProvider).valueOrNull ?? const [];
  final holidays = ref.watch(holidaysProvider).valueOrNull ?? const [];
  final sessions = ref.watch(sessionsProvider).valueOrNull ?? const [];

  final holidayMap = {
    for (final h in holidays) LocalDate.parse(h.date): h.label,
  };

  return ProjectionEngine.summarizeSemester(
    semester: AttendanceRepository.toSemesterConfig(sem),
    subjects: subjects.map(AttendanceRepository.toSubjectConfig).toList(),
    slots: slots.map(AttendanceRepository.toSlotConfig).toList(),
    holidaysByDate: holidayMap,
    persistedSessions:
        sessions.map(AttendanceRepository.toSessionRecord).toList(),
    policy: AttendanceRepository.toAttendancePolicy(settings),
    asOfDate: LocalDate.fromDateTime(DateTime.now()),
  );
});

/// Reactive resolved sessions for any given [LocalDate].
final dayScheduleProvider =
    Provider.family<List<ResolvedSession>, LocalDate>((ref, date) {
  final sem = ref.watch(activeSemesterProvider).valueOrNull;
  if (sem == null) return const [];

  final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
  final slots = ref.watch(slotsProvider).valueOrNull ?? const [];
  final holidays = ref.watch(holidaysProvider).valueOrNull ?? const [];
  final sessions = ref.watch(sessionsProvider).valueOrNull ?? const [];

  return ScheduleResolver.resolveDay(
    date: date,
    semester: AttendanceRepository.toSemesterConfig(sem),
    subjectsById: {
      for (final s in subjects) s.id: AttendanceRepository.toSubjectConfig(s),
    },
    slots: slots.map(AttendanceRepository.toSlotConfig).toList(),
    holidaysByDate: {
      for (final h in holidays) LocalDate.parse(h.date): h.label,
    },
    persistedSessions:
        sessions.map(AttendanceRepository.toSessionRecord).toList(),
  );
});
