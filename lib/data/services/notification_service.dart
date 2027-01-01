import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show BooleanExpressionOperators;
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../db/app_database.dart';
import '../repositories/attendance_repository.dart';
import 'home_widget_service.dart';

/// Top-level background entry point when user taps a notification action button.
@pragma('vm:entry-point')
Future<void> notificationTapBackground(NotificationResponse response) async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.handleActionResponse(response);
}

class NotificationDiagnostics {
  const NotificationDiagnostics({
    required this.notificationsGranted,
    required this.exactAlarmsGranted,
    required this.batteryOptimizationIgnored,
  });

  final bool notificationsGranted;
  final bool exactAlarmsGranted;
  final bool batteryOptimizationIgnored;
}

class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static const String classChannelId = 'class_reminders';
  static const String promptChannelId = 'attendance_prompts';
  static const String criticalChannelId = 'critical_attendance';
  static const String warningChannelId = 'headroom_warnings';
  static const String deadlineChannelId = 'planner_deadlines';

  static Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();
    try {
      final tzName = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(tzName));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('UTC'));
    }

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (resp) async {
        await handleActionResponse(resp);
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          classChannelId,
          'Class & Evening Reminders',
          description: 'Before-class reminders and tomorrow schedule summary',
          importance: Importance.high,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          promptChannelId,
          'Post-Class Attendance Prompts',
          description: 'Quick Did-you-attend prompts with action buttons',
          importance: Importance.high,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          criticalChannelId,
          'Critical Attendance Alerts',
          description: 'High-priority alerts when a subject drops below minimum',
          importance: Importance.max,
          enableVibration: true,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          warningChannelId,
          'Low Headroom Warnings',
          description: 'Warnings when only 1 skip remains in a subject',
          importance: Importance.defaultImportance,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          deadlineChannelId,
          'Planner Deadlines',
          description: 'Reminders for assignments, lab records, and exams',
          importance: Importance.high,
        ),
      );
    }

    _initialized = true;
  }

  static Future<void> handleActionResponse(NotificationResponse response) async {
    final actionId = response.actionId;
    final payloadStr = response.payload;
    if (actionId == null || payloadStr == null || payloadStr.isEmpty) return;

    final status = switch (actionId) {
      'mark_present' => AttendanceStatus.present,
      'mark_absent' => AttendanceStatus.absent,
      'mark_cancelled' => AttendanceStatus.cancelled,
      _ => null,
    };
    if (status == null) return;

    Map<String, dynamic> data;
    try {
      data = jsonDecode(payloadStr) as Map<String, dynamic>;
    } catch (_) {
      return;
    }

    final semesterId = data['semesterId'] as int?;
    final slotId = data['slotId'] as int?;
    final dateStr = data['date'] as String?;
    final subjectId = data['subjectId'] as int?;
    if (semesterId == null || dateStr == null) return;
    final date = LocalDate.tryParse(dateStr);
    if (date == null) return;

    final db = AppDatabase();
    try {
      final repo = AttendanceRepository(db);
      if (slotId != null) {
        await repo.markSlotByDate(
          semesterId: semesterId,
          date: date,
          timetableSlotId: slotId,
          status: status,
        );
      } else if (data['sessionId'] is int) {
        final sessionId = data['sessionId'] as int;
        final existing = await (db.select(db.classSessions)
              ..where((c) => c.id.equals(sessionId)))
            .getSingleOrNull();
        if (existing != null) {
          await repo.markSession(
            semesterId: semesterId,
            session: ResolvedSession(
              sessionId: existing.id,
              date: date,
              timetableSlotId: existing.timetableSlotId,
              subjectId: existing.subjectId,
              startMinutes: existing.startMinutes,
              endMinutes: existing.endMinutes,
              room: existing.room,
              sessionUnits: 1,
              sessionKind: SessionKind.regular,
              status: AttendanceStatus.pending,
              isHoliday: false,
            ),
            newStatus: status,
          );
        }
      }

      await initialize();
      await HomeWidgetService.syncFromRepo(repo);

      if (subjectId != null) {
        await evaluateThresholdAlerts(
          repo: repo,
          semesterId: semesterId,
          subjectId: subjectId,
        );
      }
    } finally {
      await db.close();
    }
  }

  /// Checks if [subjectId] dropped below minimum or reached 1 skip left,
  /// firing an immediate alert on the appropriate channel.
  static Future<void> evaluateThresholdAlerts({
    required AttendanceRepository repo,
    required int semesterId,
    required int subjectId,
  }) async {
    final settings = await repo.getSettings();
    final summaries = await repo.computeSemesterSummaries(
      semesterId: semesterId,
      asOfDate: LocalDate.fromDateTime(DateTime.now()),
    );
    final summary =
        summaries.where((s) => s.subject.id == subjectId).firstOrNull;
    if (summary == null) return;

    final hr = summary.headroom;
    if (hr.heldHalfUnits == 0) return;

    if (!hr.isAtOrAboveMin && settings.criticalAlertEnabled) {
      await _plugin.show(
        40000 + subjectId,
        'Critical: ${summary.subject.code} below minimum',
        '${summary.subject.name} is at ${hr.percentage.toStringAsFixed(1)}%. ${hr.summaryText}.',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            criticalChannelId,
            'Critical Attendance Alerts',
            importance: Importance.max,
            priority: Priority.max,
          ),
        ),
      );
    } else if (hr.isAtOrAboveMin &&
        hr.canSkipSessions == 1 &&
        settings.lowHeadroomWarningEnabled) {
      await _plugin.show(
        50000 + subjectId,
        'Warning: 1 skip left in ${summary.subject.code}',
        '${summary.subject.name} is at ${hr.percentage.toStringAsFixed(1)}% — only 1 skip remains.',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            warningChannelId,
            'Low Headroom Warnings',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
        ),
      );
    }
  }

  static Future<NotificationDiagnostics> checkDiagnostics() async {
    if (!Platform.isAndroid) {
      return const NotificationDiagnostics(
        notificationsGranted: true,
        exactAlarmsGranted: true,
        batteryOptimizationIgnored: true,
      );
    }
    final notif = await Permission.notification.isGranted;
    final exact = await Permission.scheduleExactAlarm.isGranted;
    final battery = await Permission.ignoreBatteryOptimizations.isGranted;
    return NotificationDiagnostics(
      notificationsGranted: notif,
      exactAlarmsGranted: exact,
      batteryOptimizationIgnored: battery,
    );
  }

  static Future<void> requestAllPermissions() async {
    if (!Platform.isAndroid) return;
    await initialize();
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();
    await androidPlugin?.requestExactAlarmsPermission();
  }

  static Future<void> requestBatteryExemption() async {
    if (!Platform.isAndroid) return;
    await Permission.ignoreBatteryOptimizations.request();
  }

  /// Sends a live test notification immediately for user verification.
  static Future<void> showTestNotification() async {
    await initialize();
    await _plugin.show(
      99999,
      'Bunkmeter Notifications Ready',
      'Before-class reminders, action buttons, and critical alerts are configured.',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          classChannelId,
          'Class & Evening Reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }

  /// Cancels pending scheduled notifications and schedules the next 7 days
  /// of class reminders, post-class prompts, evening summaries, and deadlines.
  static Future<void> rescheduleAll(AttendanceRepository repo) async {
    try {
      await initialize();
      await _plugin.cancelAll();

      final settings = await repo.getSettings();
      final semId = settings.activeSemesterId;
      if (semId == null) return;

      final canExact = Platform.isAndroid
          ? (await (_plugin
                  .resolvePlatformSpecificImplementation<
                      AndroidFlutterLocalNotificationsPlugin>()
                  ?.canScheduleExactNotifications() ??
              Future<bool?>.value(false))) ==
              true
          : false;
      final scheduleMode = canExact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle;

      final now = DateTime.now();
      final today = LocalDate.fromDateTime(now);
      final summaries = await repo.computeSemesterSummaries(
        semesterId: semId,
        asOfDate: today,
      );
      final summaryById = {for (final s in summaries) s.subject.id: s};

      var idCounter = 1000;
      for (var offset = 0; offset < 7; offset++) {
        final date = today.addDays(offset);
        final daySessions = await repo.resolveDateSnapshot(
          semesterId: semId,
          date: date,
        );

        for (final s in daySessions) {
          if (s.isHoliday || s.status != AttendanceStatus.pending) continue;
          final summary = summaryById[s.subjectId];
          final code = summary?.subject.code ?? 'Class';
          final name = summary?.subject.name ?? '';
          final headroomText = summary?.headroom.summaryText ?? '';

          final classStart = DateTime(
            date.year,
            date.month,
            date.day,
            s.startMinutes ~/ 60,
            s.startMinutes % 60,
          );
          final classEnd = DateTime(
            date.year,
            date.month,
            date.day,
            s.endMinutes ~/ 60,
            s.endMinutes % 60,
          );

          // 1. Pre-class reminder.
          if (settings.preClassReminderMinutes > 0) {
            final trigger = classStart.subtract(
              Duration(minutes: settings.preClassReminderMinutes),
            );
            if (trigger.isAfter(now)) {
              await _plugin.zonedSchedule(
                idCounter++,
                '$code in ${settings.preClassReminderMinutes}m${s.room.isEmpty ? '' : ' • ${s.room}'}',
                '$name • $headroomText',
                tz.TZDateTime.from(trigger, tz.local),
                const NotificationDetails(
                  android: AndroidNotificationDetails(
                    classChannelId,
                    'Class & Evening Reminders',
                    importance: Importance.high,
                    priority: Priority.high,
                  ),
                ),
                androidScheduleMode: scheduleMode,
                uiLocalNotificationDateInterpretation:
                    UILocalNotificationDateInterpretation.absoluteTime,
              );
            }
          }

          // 2. Post-class "Did you attend?" with action buttons.
          if (settings.postClassPromptEnabled) {
            final trigger = classEnd.add(
              Duration(minutes: settings.postClassDelayMinutes),
            );
            if (trigger.isAfter(now)) {
              final payload = jsonEncode({
                'semesterId': semId,
                'slotId': s.timetableSlotId,
                'sessionId': s.sessionId,
                'subjectId': s.subjectId,
                'date': date.toIso(),
              });
              await _plugin.zonedSchedule(
                idCounter++,
                'Did you attend $code?',
                '$name (${s.timeLabel})',
                tz.TZDateTime.from(trigger, tz.local),
                const NotificationDetails(
                  android: AndroidNotificationDetails(
                    promptChannelId,
                    'Post-Class Attendance Prompts',
                    importance: Importance.high,
                    priority: Priority.high,
                    actions: [
                      AndroidNotificationAction(
                        'mark_present',
                        'Present',
                        showsUserInterface: false,
                      ),
                      AndroidNotificationAction(
                        'mark_absent',
                        'Absent',
                        showsUserInterface: false,
                      ),
                      AndroidNotificationAction(
                        'mark_cancelled',
                        'Cancelled',
                        showsUserInterface: false,
                      ),
                    ],
                  ),
                ),
                payload: payload,
                androidScheduleMode: scheduleMode,
                uiLocalNotificationDateInterpretation:
                    UILocalNotificationDateInterpretation.absoluteTime,
              );
            }
          }
        }

        // 3. Evening summary of tomorrow's classes.
        if (settings.eveningSummaryEnabled) {
          final tomorrow = date.addDays(1);
          final tomorrowSessions = await repo.resolveDateSnapshot(
            semesterId: semId,
            date: tomorrow,
          );
          if (tomorrowSessions.isNotEmpty) {
            final summaryTime = DateTime(
              date.year,
              date.month,
              date.day,
              settings.eveningSummaryMinutes ~/ 60,
              settings.eveningSummaryMinutes % 60,
            );
            if (summaryTime.isAfter(now)) {
              final preview = tomorrowSessions
                  .map(
                    (x) =>
                        '${summaryById[x.subjectId]?.subject.code ?? 'Class'} (${x.timeLabel})',
                  )
                  .join(', ');
              await _plugin.zonedSchedule(
                20000 + offset,
                "Tomorrow's Classes (${tomorrowSessions.length})",
                preview,
                tz.TZDateTime.from(summaryTime, tz.local),
                const NotificationDetails(
                  android: AndroidNotificationDetails(
                    classChannelId,
                    'Class & Evening Reminders',
                    importance: Importance.high,
                    priority: Priority.high,
                  ),
                ),
                androidScheduleMode: scheduleMode,
                uiLocalNotificationDateInterpretation:
                    UILocalNotificationDateInterpretation.absoluteTime,
              );
            }
          }
        }
      }

      // 4. Planner item deadline reminders.
      final plannerItems = await (repo.db.select(repo.db.plannerItems)
            ..where(
              (p) =>
                  p.semesterId.equals(semId) & p.isCompleted.equals(false),
            ))
          .get();
      for (final item in plannerItems) {
        final rem = item.reminderAt;
        if (rem != null && rem.isAfter(now)) {
          await _plugin.zonedSchedule(
            30000 + item.id,
            'Deadline: ${item.title}',
            'Due ${item.dueAt.toLocal().toString().substring(0, 16)}',
            tz.TZDateTime.from(rem, tz.local),
            const NotificationDetails(
              android: AndroidNotificationDetails(
                deadlineChannelId,
                'Planner Deadlines',
                importance: Importance.high,
                priority: Priority.high,
              ),
            ),
            androidScheduleMode: scheduleMode,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
          );
        }
      }
    } catch (_) {
      // Safe no-op in widget tests / desktop hosts.
    }
  }
}
