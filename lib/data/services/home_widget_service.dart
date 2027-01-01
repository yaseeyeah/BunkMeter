import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:home_widget/home_widget.dart';

import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../db/app_database.dart';
import '../repositories/attendance_repository.dart';

/// Top-level background entry point for Android home widget button taps.
@pragma('vm:entry-point')
Future<void> widgetBackgroundCallback(Uri? uri) async {
  if (uri == null || uri.host != 'mark') return;
  WidgetsFlutterBinding.ensureInitialized();

  final statusName = uri.queryParameters['status'];
  final semesterId = int.tryParse(uri.queryParameters['sem'] ?? '');
  final slotId = int.tryParse(uri.queryParameters['slot'] ?? '');
  final dateStr = uri.queryParameters['date'];

  if (statusName == null ||
      semesterId == null ||
      slotId == null ||
      dateStr == null) {
    return;
  }

  final status = AttendanceStatus.values.firstWhere(
    (e) => e.name == statusName,
    orElse: () => AttendanceStatus.present,
  );
  final date = LocalDate.tryParse(dateStr);
  if (date == null) return;

  final db = AppDatabase();
  try {
    final repo = AttendanceRepository(db);
    await repo.markSlotByDate(
      semesterId: semesterId,
      date: date,
      timetableSlotId: slotId,
      status: status,
    );
    await HomeWidgetService.syncFromRepo(repo);
  } finally {
    await db.close();
  }
}

class HomeWidgetService {
  const HomeWidgetService._();

  static const String _androidProviderName = 'AttendanceWidgetProvider';

  static Future<void> initialize() async {
    try {
      await HomeWidget.registerInteractivityCallback(widgetBackgroundCallback);
    } catch (_) {
      // Ignore on unsupported test/desktop environments.
    }
  }

  static Future<void> syncFromRepo(AttendanceRepository repo) async {
    try {
      final settings = await repo.getSettings();
      if (settings.activeSemesterId == null) {
        await _saveData(
          title: 'Bunkmeter',
          subtitle: 'Set up your semester to begin',
          headroom: '',
          markPayload: '',
        );
        return;
      }

      final semId = settings.activeSemesterId!;
      final today = LocalDate.fromDateTime(DateTime.now());
      final sessions = await repo.resolveDateSnapshot(
        semesterId: semId,
        date: today,
      );
      final summaries = await repo.computeSemesterSummaries(
        semesterId: semId,
        asOfDate: today,
      );
      final summaryById = {for (final s in summaries) s.subject.id: s};

      final now = DateTime.now();
      final nowMinutes = now.hour * 60 + now.minute;

      final target = sessions
              .where(
                (s) =>
                    s.status == AttendanceStatus.pending &&
                    s.endMinutes > nowMinutes,
              )
              .firstOrNull ??
          sessions.where((s) => s.status == AttendanceStatus.pending).firstOrNull;

      if (target == null) {
        final safeCount = summaries
            .where((s) => s.headroom.health == HeadroomHealth.safe)
            .length;
        await _saveData(
          title: 'All clear today',
          subtitle: sessions.isEmpty
              ? 'No classes scheduled today'
              : '${sessions.length} classes marked',
          headroom: '$safeCount/${summaries.length} subjects safe',
          markPayload: '',
        );
        return;
      }

      final summary = summaryById[target.subjectId];
      final subjCode = summary?.subject.code ?? 'Class';
      final subjName = summary?.subject.name ?? '';
      final hrText = summary == null
          ? ''
          : '${summary.headroom.heldHalfUnits == 0 ? '--' : '${summary.headroom.percentage.toStringAsFixed(1)}%'} • ${summary.headroom.summaryText}';

      final payload = target.timetableSlotId != null
          ? 'sem=$semId&slot=${target.timetableSlotId}&date=${today.toIso()}'
          : '';

      await _saveData(
        title: '$subjCode • $subjName',
        subtitle:
            '${target.timeLabel}${target.room.isEmpty ? '' : ' • ${target.room}'}',
        headroom: hrText,
        markPayload: payload,
      );
    } catch (_) {
      // Ignore widget sync errors in headless/test contexts.
    }
  }

  static Future<void> _saveData({
    required String title,
    required String subtitle,
    required String headroom,
    required String markPayload,
  }) async {
    await HomeWidget.saveWidgetData<String>('title', title);
    await HomeWidget.saveWidgetData<String>('subtitle', subtitle);
    await HomeWidget.saveWidgetData<String>('headroom', headroom);
    await HomeWidget.saveWidgetData<String>('mark_payload', markPayload);
    await HomeWidget.saveWidgetData<String>(
      'updated_at',
      jsonEncode(DateTime.now().toIso8601String()),
    );
    await HomeWidget.updateWidget(androidName: _androidProviderName);
  }
}
