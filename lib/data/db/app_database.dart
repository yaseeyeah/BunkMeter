import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/calculations/grades_calculator.dart' as grades;
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Semesters,
    Subjects,
    TimetableSlots,
    Holidays,
    LeaveLogs,
    ClassSessions,
    PlannerItems,
    InternalMarks,
    GradeScales,
    GradeScaleEntries,
    PastSemesters,
    SubjectGrades,
    AppSettingsTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openDefaultConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaults();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<void> _seedDefaults() async {
    await into(appSettingsTable).insert(
      const AppSettingsTableCompanion(id: Value(1)),
      mode: InsertMode.insertOrIgnore,
    );

    final scaleId = await into(gradeScales).insert(
      const GradeScalesCompanion(
        name: Value('Standard 10-Point'),
        isDefault: Value(true),
      ),
    );

    final entries = grades.GradeScaleEntry.defaultTenPointScale;
    for (var i = 0; i < entries.length; i++) {
      final e = entries[i];
      await into(gradeScaleEntries).insert(
        GradeScaleEntriesCompanion.insert(
          scaleId: scaleId,
          letter: e.letter,
          minScore: e.minScore,
          gradePoint: e.gradePoint,
          sortOrder: Value(i),
        ),
      );
    }
  }

  static QueryExecutor _openDefaultConnection() {
    return driftDatabase(name: 'attend_flow_db');
  }
}
