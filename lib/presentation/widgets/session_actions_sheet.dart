import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers.dart';
import '../../data/db/app_database.dart';
import '../../data/services/home_widget_service.dart';
import '../../data/services/notification_service.dart';
import '../../domain/calculations/projection_engine.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../theme/app_theme.dart';

/// Marks [session] with [newStatus] and displays an Undo snackbar.
Future<void> markSessionWithUndo({
  required BuildContext context,
  required WidgetRef ref,
  required int semesterId,
  required ResolvedSession session,
  required AttendanceStatus newStatus,
  required String subjectLabel,
}) async {
  final repo = ref.read(repositoryProvider);
  final result = await repo.markSession(
    semesterId: semesterId,
    session: session,
    newStatus: newStatus,
  );
  await NotificationService.evaluateThresholdAlerts(
    repo: repo,
    semesterId: semesterId,
    subjectId: session.subjectId,
  );
  await NotificationService.rescheduleAll(repo);
  await HomeWidgetService.syncFromRepo(repo);
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('$subjectLabel marked ${newStatus.label}'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () async {
            await repo.revertMark(
              sessionId: result.sessionId,
              previousStatus: result.previousStatus,
              deleteIfCreated: result.wasCreated,
            );
            await NotificationService.rescheduleAll(repo);
            await HomeWidgetService.syncFromRepo(repo);
          },
        ),
      ),
    );
}

/// Marks all [sessions] with [newStatus] and displays an Undo snackbar.
Future<void> markWholeDayWithUndo({
  required BuildContext context,
  required WidgetRef ref,
  required int semesterId,
  required List<ResolvedSession> sessions,
  required AttendanceStatus newStatus,
}) async {
  final repo = ref.read(repositoryProvider);
  final history = <({int sessionId, AttendanceStatus previousStatus, bool wasCreated})>[];
  for (final s in sessions) {
    final res = await repo.markSession(
      semesterId: semesterId,
      session: s,
      newStatus: newStatus,
    );
    history.add(res);
  }
  await NotificationService.rescheduleAll(repo);
  await HomeWidgetService.syncFromRepo(repo);
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          'Marked all ${sessions.length} classes as ${newStatus.label}',
        ),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () async {
            for (final item in history) {
              await repo.revertMark(
                sessionId: item.sessionId,
                previousStatus: item.previousStatus,
                deleteIfCreated: item.wasCreated,
              );
            }
            await NotificationService.rescheduleAll(repo);
            await HomeWidgetService.syncFromRepo(repo);
          },
        ),
      ),
    );
}

/// Reusable session card used by Today and Calendar screens.
class SessionCard extends ConsumerWidget {
  const SessionCard({
    super.key,
    required this.semesterId,
    required this.session,
    required this.subject,
    required this.summary,
    required this.allSubjects,
  });

  final int semesterId;
  final ResolvedSession session;
  final Subject? subject;
  final SubjectAttendanceSummary? summary;
  final List<Subject> allSubjects;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final color =
        subject != null ? Color(subject!.colorValue) : scheme.primary;
    final headroom = summary?.headroom;
    final healthColor = headroom != null
        ? AppTheme.healthColor(headroom.health, brightness)
        : scheme.outline;
    final subjectTitle =
        subject != null ? '${subject!.code} • ${subject!.name}' : 'Class';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openMoreSheet(context, ref, subjectTitle),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 6, color: color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              subjectTitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                          _StatusBadge(status: session.status),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 10,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.schedule, size: 15),
                              const SizedBox(width: 4),
                              Text(session.timeLabel),
                            ],
                          ),
                          if (session.room.isNotEmpty)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.room_outlined, size: 15),
                                const SizedBox(width: 4),
                                Text(session.room),
                              ],
                            ),
                          if (session.sessionUnits > 1)
                            Chip(
                              visualDensity: VisualDensity.compact,
                              label: Text('${session.sessionUnits}h'),
                            ),
                          if (session.sessionKind != SessionKind.regular)
                            Chip(
                              visualDensity: VisualDensity.compact,
                              label: Text(session.sessionKind.label),
                            ),
                        ],
                      ),
                      if (headroom != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          '${headroom.heldHalfUnits == 0 ? '--' : '${headroom.percentage.toStringAsFixed(1)}%'} • ${headroom.summaryText}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: healthColor,
                          ),
                        ),
                      ],
                      if (session.note != null && session.note!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.sticky_note_2_outlined,
                              size: 15,
                              color: scheme.secondary,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                session.note!,
                                style: Theme.of(context).textTheme.bodySmall,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.tonalIcon(
                              onPressed: () => markSessionWithUndo(
                                context: context,
                                ref: ref,
                                semesterId: semesterId,
                                session: session,
                                newStatus: AttendanceStatus.present,
                                subjectLabel: subject?.code ?? 'Class',
                              ),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 44),
                                backgroundColor:
                                    session.status == AttendanceStatus.present
                                        ? Colors.green.withValues(alpha: 0.22)
                                        : null,
                              ),
                              icon: const Icon(Icons.check, size: 18),
                              label: const Text('Present'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => markSessionWithUndo(
                                context: context,
                                ref: ref,
                                semesterId: semesterId,
                                session: session,
                                newStatus: AttendanceStatus.absent,
                                subjectLabel: subject?.code ?? 'Class',
                              ),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(0, 44),
                                backgroundColor:
                                    session.status == AttendanceStatus.absent
                                        ? scheme.errorContainer
                                        : null,
                              ),
                              icon: const Icon(Icons.close, size: 18),
                              label: const Text('Absent'),
                            ),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            tooltip: 'More options',
                            onPressed: () =>
                                _openMoreSheet(context, ref, subjectTitle),
                            icon: const Icon(Icons.more_vert),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openMoreSheet(
    BuildContext context,
    WidgetRef ref,
    String subjectTitle,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subjectTitle,
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
              Text(
                '${session.date.toIso()} • ${session.timeLabel}',
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Text(
                'Mark Attendance Status',
                style: Theme.of(ctx).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final st in [
                    AttendanceStatus.present,
                    AttendanceStatus.absent,
                    AttendanceStatus.late,
                    AttendanceStatus.dutyLeave,
                    AttendanceStatus.medicalLeave,
                    AttendanceStatus.cancelled,
                    AttendanceStatus.holiday,
                    AttendanceStatus.pending,
                  ])
                    ChoiceChip(
                      label: Text(
                        st == AttendanceStatus.pending ? 'Clear / Pending' : st.label,
                      ),
                      selected: session.status == st,
                      onSelected: (_) {
                        Navigator.pop(ctx);
                        markSessionWithUndo(
                          context: context,
                          ref: ref,
                          semesterId: semesterId,
                          session: session,
                          newStatus: st,
                          subjectLabel: subject?.code ?? 'Class',
                        );
                      },
                    ),
                ],
              ),
              const Divider(height: 24),
              ListTile(
                leading: const Icon(Icons.note_add_outlined),
                title: Text(
                  session.note == null ? 'Add Session Note' : 'Edit Session Note',
                ),
                subtitle:
                    session.note == null ? null : Text(session.note!),
                onTap: () {
                  Navigator.pop(ctx);
                  _showNoteDialog(context, ref);
                },
              ),
              ListTile(
                leading: const Icon(Icons.swap_horiz),
                title: const Text('Substitute Subject'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showSubstituteDialog(context, ref);
                },
              ),
              ListTile(
                leading: const Icon(Icons.event_repeat),
                title: const Text('Reschedule Class'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showRescheduleDialog(context, ref);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showNoteDialog(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController(text: session.note ?? '');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Session Note'),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Topics covered, homework, announcements...',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(repositoryProvider).updateSessionNote(
            semesterId: semesterId,
            session: session,
            note: ctrl.text,
          );
    }
    ctrl.dispose();
  }

  Future<void> _showSubstituteDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    if (allSubjects.isEmpty) return;
    var selectedId = session.subjectId;
    final roomCtrl = TextEditingController(text: session.room);

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Substitute Subject'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                initialValue: selectedId,
                decoration: const InputDecoration(labelText: 'Taking Subject'),
                items: [
                  for (final s in allSubjects)
                    DropdownMenuItem(
                      value: s.id,
                      child: Text('${s.code} • ${s.name}'),
                    ),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => selectedId = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: roomCtrl,
                decoration: const InputDecoration(labelText: 'Room'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).substituteSession(
            semesterId: semesterId,
            session: session,
            newSubjectId: selectedId,
            roomOverride: roomCtrl.text.trim(),
          );
    }
    roomCtrl.dispose();
  }

  Future<void> _showRescheduleDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    var targetDate = session.date;
    var start = TimeOfDay(
      hour: session.startMinutes ~/ 60,
      minute: session.startMinutes % 60,
    );
    var end = TimeOfDay(
      hour: session.endMinutes ~/ 60,
      minute: session.endMinutes % 60,
    );
    final roomCtrl = TextEditingController(text: session.room);

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Reschedule Class'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  final dt = await showDatePicker(
                    context: ctx,
                    initialDate: targetDate.toDateTime(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2035),
                  );
                  if (dt != null) {
                    setLocal(() => targetDate = LocalDate.fromDateTime(dt));
                  }
                },
                icon: const Icon(Icons.event),
                label: Text('New Date: ${targetDate.toIso()}'),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final p = await showTimePicker(
                          context: ctx,
                          initialTime: start,
                        );
                        if (p != null) setLocal(() => start = p);
                      },
                      child: Text('Start: ${start.format(ctx)}'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final p = await showTimePicker(
                          context: ctx,
                          initialTime: end,
                        );
                        if (p != null) setLocal(() => end = p);
                      },
                      child: Text('End: ${end.format(ctx)}'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: roomCtrl,
                decoration: const InputDecoration(labelText: 'Room'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (end.hour * 60 + end.minute <=
                    start.hour * 60 + start.minute) {
                  return;
                }
                Navigator.pop(ctx, true);
              },
              child: const Text('Move'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).rescheduleSession(
            semesterId: semesterId,
            session: session,
            targetDate: targetDate,
            targetStartMinutes: start.hour * 60 + start.minute,
            targetEndMinutes: end.hour * 60 + end.minute,
            targetRoom: roomCtrl.text.trim(),
          );
    }
    roomCtrl.dispose();
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final AttendanceStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg) = switch (status) {
      AttendanceStatus.present => (
          Colors.green.withValues(alpha: 0.16),
          Colors.green.shade800
        ),
      AttendanceStatus.absent => (scheme.errorContainer, scheme.onErrorContainer),
      AttendanceStatus.late ||
      AttendanceStatus.dutyLeave ||
      AttendanceStatus.medicalLeave =>
        (scheme.tertiaryContainer, scheme.onTertiaryContainer),
      AttendanceStatus.cancelled ||
      AttendanceStatus.holiday =>
        (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
      AttendanceStatus.pending =>
        (scheme.secondaryContainer, scheme.onSecondaryContainer),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).brightness == Brightness.dark &&
                  status == AttendanceStatus.present
              ? Colors.green.shade200
              : fg,
        ),
      ),
    );
  }
}

/// Dialog for adding an ad-hoc extra class on [date].
Future<void> showAddExtraClassDialog({
  required BuildContext context,
  required WidgetRef ref,
  required int semesterId,
  required LocalDate date,
  required List<Subject> subjects,
}) async {
  if (subjects.isEmpty) return;
  var subjectId = subjects.first.id;
  var start = const TimeOfDay(hour: 16, minute: 0);
  var end = const TimeOfDay(hour: 17, minute: 0);
  final roomCtrl = TextEditingController();

  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setLocal) => AlertDialog(
        title: Text('Add Extra Class (${date.toIso()})'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<int>(
              initialValue: subjectId,
              decoration: const InputDecoration(labelText: 'Subject'),
              items: [
                for (final s in subjects)
                  DropdownMenuItem(
                    value: s.id,
                    child: Text('${s.code} • ${s.name}'),
                  ),
              ],
              onChanged: (v) {
                if (v != null) setLocal(() => subjectId = v);
              },
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final p = await showTimePicker(
                        context: ctx,
                        initialTime: start,
                      );
                      if (p != null) setLocal(() => start = p);
                    },
                    child: Text('Start: ${start.format(ctx)}'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final p = await showTimePicker(
                        context: ctx,
                        initialTime: end,
                      );
                      if (p != null) setLocal(() => end = p);
                    },
                    child: Text('End: ${end.format(ctx)}'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: roomCtrl,
              decoration: const InputDecoration(labelText: 'Room (optional)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (end.hour * 60 + end.minute <=
                  start.hour * 60 + start.minute) {
                return;
              }
              Navigator.pop(ctx, true);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    ),
  );

  if (ok == true) {
    await ref.read(repositoryProvider).addExtraClass(
          semesterId: semesterId,
          date: date,
          subjectId: subjectId,
          startMinutes: start.hour * 60 + start.minute,
          endMinutes: end.hour * 60 + end.minute,
          room: roomCtrl.text.trim(),
        );
  }
  roomCtrl.dispose();
}
