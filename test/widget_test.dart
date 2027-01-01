import 'package:attend_flow/application/providers.dart';
import 'package:attend_flow/data/db/app_database.dart';
import 'package:attend_flow/data/repositories/attendance_repository.dart';
import 'package:attend_flow/domain/parsers/markdown_timetable_parser.dart';
import 'package:attend_flow/main.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('First-run shows Semester Setup onboarding screen',
      (tester) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db = AppDatabase(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
        child: const AttendFlowApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Semester Setup'), findsOneWidget);
    expect(find.text('Semester & Attendance Goal'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await db.close();
  });

  testWidgets('Active semester renders all 5 navigation tabs and subjects',
      (tester) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db = AppDatabase(NativeDatabase.memory());
    final repo = AttendanceRepository(db);
    final parsed =
        MarkdownTimetableParser.parse(MarkdownTimetableParser.sampleTemplate);
    await repo.createSemesterFromParsed(parsed: parsed);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
        child: const AttendFlowApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('S4'), findsOneWidget);
    expect(find.text('Today'), findsWidgets);
    expect(find.text('Subjects'), findsOneWidget);
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Planner'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    // Navigate to Subjects tab.
    await tester.tap(find.text('Subjects'));
    await tester.pumpAndSettle();
    expect(find.text('MA201 • Mathematics'), findsOneWidget);
    expect(find.text('CS202L • Programming Lab'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await db.close();
  });
}
