import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers.dart';
import '../../data/services/notification_service.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../screens/timetable_editor_screen.dart';
import '../widgets/session_actions_sheet.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sem = ref.watch(activeSemesterProvider).valueOrNull;
    if (sem == null) return const SizedBox.shrink();

    final selectedDate = ref.watch(selectedDateProvider);
    final today = LocalDate.fromDateTime(DateTime.now());
    final sessions = ref.watch(dayScheduleProvider(selectedDate));
    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
    final holidays = ref.watch(holidaysProvider).valueOrNull ?? const [];
    final summaries = ref.watch(semesterSummariesProvider);

    final subjById = {for (final s in subjects) s.id: s};
    final summaryBySubjId = {for (final s in summaries) s.subject.id: s};

    final holidayMatch =
        holidays.where((h) => h.date == selectedDate.toIso()).firstOrNull;

    final alertSummaries = summaries
        .where(
          (s) =>
              s.headroom.health == HeadroomHealth.belowMinimum ||
              s.headroom.health == HeadroomHealth.unreachable ||
              (s.headroom.health == HeadroomHealth.warning &&
                  s.headroom.canSkipSessions <= 1 &&
                  s.headroom.heldHalfUnits > 0),
        )
        .toList();

    final now = DateTime.now();
    final nowMinutes = now.hour * 60 + now.minute;
    final nextSession = selectedDate == today
        ? sessions.where((s) => s.endMinutes > nowMinutes).firstOrNull
        : null;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 92),
        children: [
          _DateHeader(
            selectedDate: selectedDate,
            today: today,
            onSelect: (d) =>
                ref.read(selectedDateProvider.notifier).state = d,
          ),
          const SizedBox(height: 12),
          if (holidayMatch != null)
            Card(
              color: Theme.of(context).colorScheme.tertiaryContainer,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.celebration_outlined),
                title: Text('Holiday: ${holidayMatch.label}'),
                subtitle: const Text('Regular classes & reminders paused'),
                trailing: IconButton(
                  tooltip: 'Remove holiday',
                  onPressed: () async {
                    final repo = ref.read(repositoryProvider);
                    await repo.deleteHoliday(holidayMatch.id);
                    await NotificationService.rescheduleAll(repo);
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          if (alertSummaries.isNotEmpty)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Theme.of(context).colorScheme.onErrorContainer,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Attendance Alerts (${alertSummaries.length})',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onErrorContainer,
                                  ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    for (final item in alertSummaries.take(3))
                      Text(
                        '• ${item.subject.code}: ${item.headroom.percentage.toStringAsFixed(1)}% — ${item.headroom.summaryText}',
                        style: TextStyle(
                          fontSize: 13,
                          color:
                              Theme.of(context).colorScheme.onErrorContainer,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          if (nextSession != null) ...[
            _NextClassHero(
              session: nextSession,
              subjectName: subjById[nextSession.subjectId]?.name ?? 'Class',
              subjectCode: subjById[nextSession.subjectId]?.code ?? '',
              headroomText:
                  summaryBySubjId[nextSession.subjectId]?.headroom.summaryText ??
                      '',
              nowMinutes: nowMinutes,
            ),
            const SizedBox(height: 12),
          ],
          if (sessions.isNotEmpty) ...[
            Row(
              children: [
                Text(
                  'Classes (${sessions.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Spacer(),
                MenuAnchor(
                  builder: (context, controller, child) =>
                      FilledButton.tonalIcon(
                    onPressed: () => controller.isOpen
                        ? controller.close()
                        : controller.open(),
                    icon: const Icon(Icons.done_all, size: 18),
                    label: const Text('Mark whole day'),
                  ),
                  menuChildren: [
                    for (final status in [
                      AttendanceStatus.present,
                      AttendanceStatus.absent,
                      AttendanceStatus.cancelled,
                      AttendanceStatus.holiday,
                    ])
                      MenuItemButton(
                        onPressed: () => markWholeDayWithUndo(
                          context: context,
                          ref: ref,
                          semesterId: sem.id,
                          sessions: sessions,
                          newStatus: status,
                        ),
                        child: Text('All ${status.label}'),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            for (final s in sessions)
              SessionCard(
                semesterId: sem.id,
                session: s,
                subject: subjById[s.subjectId],
                summary: summaryBySubjId[s.subjectId],
                allSubjects: subjects,
              ),
          ] else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      holidayMatch != null
                          ? Icons.beach_access_outlined
                          : Icons.event_available_outlined,
                      size: 48,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      holidayMatch != null
                          ? 'Enjoy your holiday!'
                          : 'No classes scheduled for this day',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subjects.isEmpty
                          ? 'Add subjects and weekly slots in the Timetable Editor.'
                          : 'Use + Extra Class below if a makeup session was scheduled.',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    if (subjects.isEmpty) ...[
                      const SizedBox(height: 12),
                      FilledButton.tonal(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const TimetableEditorScreen(),
                          ),
                        ),
                        child: const Text('Open Timetable Editor'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: subjects.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () => showAddExtraClassDialog(
                context: context,
                ref: ref,
                semesterId: sem.id,
                date: selectedDate,
                subjects: subjects,
              ),
              icon: const Icon(Icons.add),
              label: const Text('Extra Class'),
            ),
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader({
    required this.selectedDate,
    required this.today,
    required this.onSelect,
  });

  final LocalDate selectedDate;
  final LocalDate today;
  final void Function(LocalDate date) onSelect;

  @override
  Widget build(BuildContext context) {
    final dt = selectedDate.toDateTime();
    final formatted = DateFormat('EEE, MMM d, yyyy').format(dt);
    final isToday = selectedDate == today;

    return Row(
      children: [
        IconButton(
          tooltip: 'Previous day',
          onPressed: () => onSelect(selectedDate.addDays(-1)),
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: dt,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (picked != null) onSelect(LocalDate.fromDateTime(picked));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  Text(
                    isToday ? 'Today • $formatted' : formatted,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!isToday)
          TextButton(
            onPressed: () => onSelect(today),
            child: const Text('Today'),
          ),
        IconButton(
          tooltip: 'Next day',
          onPressed: () => onSelect(selectedDate.addDays(1)),
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class _NextClassHero extends StatelessWidget {
  const _NextClassHero({
    required this.session,
    required this.subjectName,
    required this.subjectCode,
    required this.headroomText,
    required this.nowMinutes,
  });

  final ResolvedSession session;
  final String subjectName;
  final String subjectCode;
  final String headroomText;
  final int nowMinutes;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ongoing = nowMinutes >= session.startMinutes &&
        nowMinutes < session.endMinutes;
    final minsUntil = session.startMinutes - nowMinutes;

    final timingLabel = ongoing
        ? 'In progress • ends in ${session.endMinutes - nowMinutes}m'
        : minsUntil < 60
            ? 'Starts in ${minsUntil}m'
            : 'Starts in ${minsUntil ~/ 60}h ${minsUntil % 60}m';

    return Card(
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  ongoing ? Icons.play_circle_outline : Icons.upcoming_outlined,
                  color: scheme.onPrimaryContainer,
                ),
                const SizedBox(width: 8),
                Text(
                  ongoing ? 'Current Class' : 'Next Class',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                ),
                const Spacer(),
                Text(
                  timingLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$subjectCode • $subjectName',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '${session.timeLabel}${session.room.isEmpty ? '' : ' • Room ${session.room}'}',
              style: TextStyle(color: scheme.onPrimaryContainer),
            ),
            if (headroomText.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                headroomText,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
