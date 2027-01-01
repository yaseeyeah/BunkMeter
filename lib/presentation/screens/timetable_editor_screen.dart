import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../application/providers.dart';
import '../../data/db/app_database.dart';
import '../../data/repositories/attendance_repository.dart';
import '../../domain/calculations/headroom_calculator.dart';
import '../../domain/models/enums.dart';
import '../../domain/parsers/markdown_timetable_parser.dart';
import '../widgets/markdown_timetable_sheet.dart';

/// Manual editor for Subjects & Weekly Timetable + Markdown Import/Export.
class TimetableEditorScreen extends ConsumerStatefulWidget {
  const TimetableEditorScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  ConsumerState<TimetableEditorScreen> createState() =>
      _TimetableEditorScreenState();
}

class _TimetableEditorScreenState extends ConsumerState<TimetableEditorScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  void initState() {
    super.initState();
    _tabs = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 2),
    );
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sem = ref.watch(activeSemesterProvider).valueOrNull;
    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
    final slots = ref.watch(slotsProvider).valueOrNull ?? const [];

    if (sem == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Timetable Editor')),
        body: const Center(child: Text('No active semester found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Timetable • ${sem.name}'),
        bottom: TabBar(
          controller: _tabs,
          tabs: const [
            Tab(icon: Icon(Icons.book_outlined), text: 'Subjects'),
            Tab(icon: Icon(Icons.schedule), text: 'Weekly Slots'),
            Tab(icon: Icon(Icons.code), text: 'Markdown'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _buildSubjectsTab(context, sem, subjects),
          _buildSlotsTab(context, sem, subjects, slots),
          _buildMarkdownTab(context, sem, subjects, slots),
        ],
      ),
    );
  }

  Widget _buildSubjectsTab(
    BuildContext context,
    Semester sem,
    List<Subject> subjects,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FilledButton.icon(
          onPressed: () => _showSubjectDialog(context, sem, null),
          icon: const Icon(Icons.add),
          label: const Text('Add Subject'),
        ),
        const SizedBox(height: 12),
        if (subjects.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No subjects yet. Add subjects here or import a Markdown timetable.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          for (final s in subjects)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Color(s.colorValue),
                  child: Text(
                    s.code.isEmpty ? '?' : s.code.substring(0, 1),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text('${s.code} • ${s.name}'),
                subtitle: Text(
                  '${SubjectType.fromString(s.type).label} • ${s.sessionUnits}h/session • Min ${HeadroomCalculator.formatPercent(s.minBpsOverride ?? sem.defaultMinBps)}${s.faculty.isEmpty ? '' : ' • ${s.faculty}'}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Edit',
                      onPressed: () => _showSubjectDialog(context, sem, s),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: 'Delete',
                      onPressed: () =>
                          ref.read(repositoryProvider).deleteSubject(s.id),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  Widget _buildSlotsTab(
    BuildContext context,
    Semester sem,
    List<Subject> subjects,
    List<TimetableSlot> slots,
  ) {
    final subjById = {for (final s in subjects) s.id: s};

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FilledButton.icon(
          onPressed: subjects.isEmpty
              ? null
              : () => _showSlotDialog(context, sem, subjects, null),
          icon: const Icon(Icons.add),
          label: const Text('Add Weekly Class Slot'),
        ),
        const SizedBox(height: 12),
        if (slots.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No weekly slots configured yet.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          for (var dow = 1; dow <= 7; dow++) ...[
            if (slots.any((sl) => sl.dayOfWeek == dow)) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  _weekdays[dow - 1],
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              for (final sl in slots.where((x) => x.dayOfWeek == dow))
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(
                      '${subjById[sl.subjectId]?.code ?? 'Subject'} • ${subjById[sl.subjectId]?.name ?? ''}',
                    ),
                    subtitle: Text(
                      '${_fmt(sl.startMinutes)}-${_fmt(sl.endMinutes)}${sl.room.isEmpty ? '' : ' • Room ${sl.room}'}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () =>
                              _showSlotDialog(context, sem, subjects, sl),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          onPressed: () => ref
                              .read(repositoryProvider)
                              .deleteTimetableSlot(sl.id),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ],
      ],
    );
  }

  Widget _buildMarkdownTab(
    BuildContext context,
    Semester sem,
    List<Subject> subjects,
    List<TimetableSlot> slots,
  ) {
    final currentMd = MarkdownTimetableParser.exportToMarkdown(
      semester: AttendanceRepository.toSemesterConfig(sem),
      subjects: subjects.map(AttendanceRepository.toSubjectConfig).toList(),
      slots: slots.map(AttendanceRepository.toSlotConfig).toList(),
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: currentMd));
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Exported Markdown copied to clipboard'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.copy_all),
                  label: const Text('Export to Clipboard'),
                ),
                OutlinedButton.icon(
                  onPressed: () => Share.share(
                    currentMd,
                    subject: '${sem.name} Timetable.md',
                  ),
                  icon: const Icon(Icons.share),
                  label: const Text('Share .md'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        MarkdownTimetableEditor(
          key: ValueKey('${sem.id}-${subjects.length}-${slots.length}'),
          initialMarkdown: currentMd,
          applyButtonLabel: 'Import as New Active Semester',
          onApplyParsed: (parsed) async {
            await ref
                .read(repositoryProvider)
                .createSemesterFromParsed(parsed: parsed);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Imported semester "${parsed.semesterName}"'),
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> _showSubjectDialog(
    BuildContext context,
    Semester sem,
    Subject? existing,
  ) async {
    final codeCtrl = TextEditingController(text: existing?.code ?? '');
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final facultyCtrl = TextEditingController(text: existing?.faculty ?? '');
    final creditsCtrl = TextEditingController(
      text: (existing?.credits ?? 3.0).toString(),
    );
    var type = existing == null
        ? SubjectType.theory
        : SubjectType.fromString(existing.type);
    var units = existing?.sessionUnits ?? 1;
    var useCustomMin = existing?.minBpsOverride != null;
    var customMin = ((existing?.minBpsOverride ?? sem.defaultMinBps) / 100).round();
    var priorAtt = existing == null
        ? 0
        : existing.priorAttendedHalfUnits ~/ (units * 2);
    var priorHeld =
        existing == null ? 0 : existing.priorHeldHalfUnits ~/ (units * 2);
    var colorVal = existing?.colorValue ?? kSubjectColorPalette.first;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? 'Add Subject' : 'Edit Subject'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(labelText: 'Code'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<SubjectType>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: [
                    for (final t in SubjectType.values)
                      DropdownMenuItem(value: t, child: Text(t.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => type = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: facultyCtrl,
                  decoration: const InputDecoration(labelText: 'Faculty'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: creditsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Credits'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Hours/session:'),
                    const Spacer(),
                    IconButton(
                      onPressed:
                          units > 1 ? () => setLocal(() => units--) : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$units'),
                    IconButton(
                      onPressed:
                          units < 6 ? () => setLocal(() => units++) : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Custom minimum %'),
                  value: useCustomMin,
                  onChanged: (v) => setLocal(() => useCustomMin = v),
                ),
                if (useCustomMin)
                  Row(
                    children: [
                      Text('$customMin%'),
                      Expanded(
                        child: Slider(
                          value: customMin.toDouble(),
                          min: 0,
                          max: 100,
                          divisions: 20,
                          onChanged: (v) =>
                              setLocal(() => customMin = v.round()),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: '$priorAtt',
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Prior Attended',
                          isDense: true,
                        ),
                        onChanged: (v) =>
                            priorAtt = (int.tryParse(v) ?? 0).clamp(0, 500),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        initialValue: '$priorHeld',
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Prior Held',
                          isDense: true,
                        ),
                        onChanged: (v) =>
                            priorHeld = (int.tryParse(v) ?? 0).clamp(0, 500),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  children: [
                    for (final c in kSubjectColorPalette)
                      InkWell(
                        onTap: () => setLocal(() => colorVal = c),
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: Color(c),
                          child: colorVal == c
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (codeCtrl.text.trim().isEmpty ||
                    nameCtrl.text.trim().isEmpty) {
                  return;
                }
                Navigator.pop(ctx, true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final repo = ref.read(repositoryProvider);
      final credits = double.tryParse(creditsCtrl.text.trim()) ?? 3.0;
      final minOverride = useCustomMin ? customMin * 100 : null;
      final priorAttHalf = priorAtt * units * 2;
      final priorHeldHalf = priorHeld * units * 2;

      if (existing == null) {
        await repo.addSubject(
          semesterId: sem.id,
          code: codeCtrl.text,
          name: nameCtrl.text,
          type: type,
          faculty: facultyCtrl.text,
          colorValue: colorVal,
          minBpsOverride: minOverride,
          sessionUnits: units,
          priorAttendedHalfUnits: priorAttHalf,
          priorHeldHalfUnits: priorHeldHalf,
          credits: credits,
        );
      } else {
        await repo.updateSubject(
          subjectId: existing.id,
          code: codeCtrl.text,
          name: nameCtrl.text,
          type: type,
          faculty: facultyCtrl.text,
          colorValue: colorVal,
          minBpsOverride: minOverride,
          sessionUnits: units,
          priorAttendedHalfUnits: priorAttHalf,
          priorHeldHalfUnits: priorHeldHalf,
          credits: credits,
        );
      }
    }

    codeCtrl.dispose();
    nameCtrl.dispose();
    facultyCtrl.dispose();
    creditsCtrl.dispose();
  }

  Future<void> _showSlotDialog(
    BuildContext context,
    Semester sem,
    List<Subject> subjects,
    TimetableSlot? existing,
  ) async {
    var subjectId = existing?.subjectId ?? subjects.first.id;
    var dayOfWeek = existing?.dayOfWeek ?? DateTime.monday;
    var start = existing == null
        ? const TimeOfDay(hour: 9, minute: 0)
        : TimeOfDay(
            hour: existing.startMinutes ~/ 60,
            minute: existing.startMinutes % 60,
          );
    var end = existing == null
        ? const TimeOfDay(hour: 10, minute: 0)
        : TimeOfDay(
            hour: existing.endMinutes ~/ 60,
            minute: existing.endMinutes % 60,
          );
    final roomCtrl = TextEditingController(text: existing?.room ?? '');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? 'Add Slot' : 'Edit Slot'),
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
              DropdownButtonFormField<int>(
                initialValue: dayOfWeek,
                decoration: const InputDecoration(labelText: 'Weekday'),
                items: [
                  for (var d = 1; d <= 7; d++)
                    DropdownMenuItem(value: d, child: Text(_weekdays[d - 1])),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => dayOfWeek = v);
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
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final repo = ref.read(repositoryProvider);
      final sMin = start.hour * 60 + start.minute;
      final eMin = end.hour * 60 + end.minute;
      if (existing == null) {
        await repo.addTimetableSlot(
          semesterId: sem.id,
          subjectId: subjectId,
          dayOfWeek: dayOfWeek,
          startMinutes: sMin,
          endMinutes: eMin,
          room: roomCtrl.text,
        );
      } else {
        await repo.updateTimetableSlot(
          slotId: existing.id,
          subjectId: subjectId,
          dayOfWeek: dayOfWeek,
          startMinutes: sMin,
          endMinutes: eMin,
          room: roomCtrl.text,
        );
      }
    }
    roomCtrl.dispose();
  }

  static String _fmt(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }
}
