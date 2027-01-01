import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../application/providers.dart';
import '../../data/db/app_database.dart' hide GradeScaleEntry;
import '../../data/repositories/attendance_repository.dart';
import '../../data/services/notification_service.dart';
import '../../domain/calculations/grades_calculator.dart';
import '../../domain/calculations/projection_engine.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../theme/app_theme.dart';

class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  // Leave simulator state.
  late LocalDate _simFrom;
  late LocalDate _simTo;
  SimulationLeaveMode _simMode = SimulationLeaveMode.absent;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 4, vsync: this);
    final today = LocalDate.fromDateTime(DateTime.now());
    _simFrom = today;
    _simTo = today.addDays(4);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sem = ref.watch(activeSemesterProvider).valueOrNull;
    if (sem == null) return const SizedBox.shrink();

    return Column(
      children: [
        TabBar(
          controller: _tabs,
          isScrollable: true,
          tabs: const [
            Tab(icon: Icon(Icons.science_outlined), text: 'Simulator'),
            Tab(icon: Icon(Icons.checklist), text: 'Deadlines'),
            Tab(icon: Icon(Icons.medical_services_outlined), text: 'Leave Log'),
            Tab(icon: Icon(Icons.calculate_outlined), text: 'CGPA / SGPA'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              _buildSimulatorTab(context, sem),
              _buildDeadlinesTab(context, sem),
              _buildLeaveLogTab(context, sem),
              _buildGpaTab(context, sem),
            ],
          ),
        ),
      ],
    );
  }

  // --- 1. Leave Simulator ---

  Widget _buildSimulatorTab(BuildContext context, Semester sem) {
    final settings = ref.watch(settingsProvider).valueOrNull;
    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
    final slots = ref.watch(slotsProvider).valueOrNull ?? const [];
    final holidays = ref.watch(holidaysProvider).valueOrNull ?? const [];
    final sessions = ref.watch(sessionsProvider).valueOrNull ?? const [];

    if (settings == null) return const SizedBox.shrink();

    final impacts = ProjectionEngine.simulateLeave(
      semester: AttendanceRepository.toSemesterConfig(sem),
      subjects: subjects.map(AttendanceRepository.toSubjectConfig).toList(),
      slots: slots.map(AttendanceRepository.toSlotConfig).toList(),
      holidaysByDate: {
        for (final h in holidays) LocalDate.parse(h.date): h.label,
      },
      persistedSessions:
          sessions.map(AttendanceRepository.toSessionRecord).toList(),
      policy: AttendanceRepository.toAttendancePolicy(settings),
      asOfDate: LocalDate.fromDateTime(DateTime.now()),
      fromDate: _simFrom,
      toDate: _simTo,
      mode: _simMode,
    );

    final brightness = Theme.of(context).brightness;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What if I take leave from X to Y?',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final dt = await showDatePicker(
                            context: context,
                            initialDate: _simFrom.toDateTime(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (dt != null) {
                            setState(() {
                              _simFrom = LocalDate.fromDateTime(dt);
                              if (_simTo.isBefore(_simFrom)) _simTo = _simFrom;
                            });
                          }
                        },
                        icon: const Icon(Icons.event),
                        label: Text('From: ${_simFrom.toIso()}'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final dt = await showDatePicker(
                            context: context,
                            initialDate: _simTo.toDateTime(),
                            firstDate: _simFrom.toDateTime(),
                            lastDate: DateTime(2035),
                          );
                          if (dt != null) {
                            setState(() {
                              _simTo = LocalDate.fromDateTime(dt);
                            });
                          }
                        },
                        icon: const Icon(Icons.event_available),
                        label: Text('To: ${_simTo.toIso()}'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SegmentedButton<SimulationLeaveMode>(
                  segments: const [
                    ButtonSegment(
                      value: SimulationLeaveMode.absent,
                      label: Text('Count as Absent'),
                    ),
                    ButtonSegment(
                      value: SimulationLeaveMode.excused,
                      label: Text('Excused Leave'),
                    ),
                  ],
                  selected: {_simMode},
                  onSelectionChanged: (s) => setState(() => _simMode = s.first),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (impacts.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Add subjects and weekly slots to simulate leave impact.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          for (final item in impacts)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text('${item.subject.code} • ${item.subject.name}'),
                subtitle: Text(
                  '${item.affectedSessions} class(es) affected • ${item.after.summaryText}',
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${item.before.heldHalfUnits == 0 ? '--' : '${item.before.percentage.toStringAsFixed(1)}%'} → ${item.after.heldHalfUnits == 0 ? '--' : '${item.after.percentage.toStringAsFixed(1)}%'}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.healthColor(
                          item.after.health,
                          brightness,
                        ),
                      ),
                    ),
                    Text(
                      item.after.health.label,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.healthColor(
                          item.after.health,
                          brightness,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  // --- 2. Deadlines (Assignments / Labs / Exams) ---

  Widget _buildDeadlinesTab(BuildContext context, Semester sem) {
    final items = ref.watch(plannerItemsProvider).valueOrNull ?? const [];
    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
    final subjById = {for (final s in subjects) s.id: s};

    return Scaffold(
      body: items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.assignment_turned_in_outlined,
                      size: 52,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'No deadlines yet',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Track assignments, lab records, and exam dates with reminders.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 84),
              children: [
                for (final item in items)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: CheckboxListTile(
                      value: item.isCompleted,
                      onChanged: (v) async {
                        await ref
                            .read(repositoryProvider)
                            .togglePlannerItem(item.id, v ?? false);
                        await NotificationService.rescheduleAll(
                          ref.read(repositoryProvider),
                        );
                      },
                      title: Text(
                        item.title,
                        style: TextStyle(
                          decoration: item.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(
                        '${PlannerItemKind.values.firstWhere((k) => k.name == item.kind, orElse: () => PlannerItemKind.assignment).label}'
                        '${item.subjectId != null && subjById[item.subjectId] != null ? ' • ${subjById[item.subjectId]!.code}' : ''}'
                        ' • Due ${DateFormat('MMM d, HH:mm').format(item.dueAt.toLocal())}'
                        '${item.description.isEmpty ? '' : '\n${item.description}'}',
                      ),
                      secondary: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          await ref
                              .read(repositoryProvider)
                              .deletePlannerItem(item.id);
                          await NotificationService.rescheduleAll(
                            ref.read(repositoryProvider),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDeadlineDialog(context, sem, subjects),
        icon: const Icon(Icons.add),
        label: const Text('Add Deadline'),
      ),
    );
  }

  Future<void> _showAddDeadlineDialog(
    BuildContext context,
    Semester sem,
    List<Subject> subjects,
  ) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    var kind = PlannerItemKind.assignment;
    int? subjectId;
    var dueDate = DateTime.now().add(const Duration(days: 3));
    var dueTime = const TimeOfDay(hour: 17, minute: 0);
    var remindBeforeHours = 24;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('New Deadline'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<PlannerItemKind>(
                  initialValue: kind,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    for (final k in PlannerItemKind.values)
                      DropdownMenuItem(value: k, child: Text(k.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => kind = v);
                  },
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int?>(
                  initialValue: subjectId,
                  decoration: const InputDecoration(labelText: 'Subject (optional)'),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('General / None'),
                    ),
                    for (final s in subjects)
                      DropdownMenuItem<int?>(
                        value: s.id,
                        child: Text('${s.code} • ${s.name}'),
                      ),
                  ],
                  onChanged: (v) => setLocal(() => subjectId = v),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(labelText: 'Notes (optional)'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final p = await showDatePicker(
                            context: ctx,
                            initialDate: dueDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (p != null) setLocal(() => dueDate = p);
                        },
                        child: Text(DateFormat('MMM d').format(dueDate)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final p = await showTimePicker(
                            context: ctx,
                            initialTime: dueTime,
                          );
                          if (p != null) setLocal(() => dueTime = p);
                        },
                        child: Text(dueTime.format(ctx)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  initialValue: remindBeforeHours,
                  decoration: const InputDecoration(labelText: 'Reminder'),
                  items: const [
                    DropdownMenuItem(value: 0, child: Text('No reminder')),
                    DropdownMenuItem(value: 2, child: Text('2 hours before')),
                    DropdownMenuItem(value: 24, child: Text('1 day before')),
                    DropdownMenuItem(value: 48, child: Text('2 days before')),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => remindBeforeHours = v);
                  },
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
                if (titleCtrl.text.trim().isEmpty) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final dueAt = DateTime(
        dueDate.year,
        dueDate.month,
        dueDate.day,
        dueTime.hour,
        dueTime.minute,
      );
      final reminderAt = remindBeforeHours == 0
          ? null
          : dueAt.subtract(Duration(hours: remindBeforeHours));
      final repo = ref.read(repositoryProvider);
      await repo.addPlannerItem(
        semesterId: sem.id,
        subjectId: subjectId,
        kind: kind,
        title: titleCtrl.text,
        description: descCtrl.text,
        dueAt: dueAt,
        reminderAt: reminderAt,
      );
      await NotificationService.rescheduleAll(repo);
    }

    titleCtrl.dispose();
    descCtrl.dispose();
  }

  // --- 3. Leave Log with Photo Attachment ---

  Widget _buildLeaveLogTab(BuildContext context, Semester sem) {
    final logs = ref.watch(leaveLogsProvider).valueOrNull ?? const [];

    return Scaffold(
      body: logs.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.description_outlined,
                      size: 52,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'No leave records yet',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Store medical certificates, duty slips, and leave reasons locally.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 84),
              children: [
                for (final log in logs)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: log.attachmentPath != null &&
                              File(log.attachmentPath!).existsSync()
                          ? GestureDetector(
                              onTap: () => showDialog<void>(
                                context: context,
                                builder: (ctx) => Dialog(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.file(File(log.attachmentPath!)),
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx),
                                        child: const Text('Close'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(log.attachmentPath!),
                                  width: 48,
                                  height: 48,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : const CircleAvatar(
                              child: Icon(Icons.note_outlined),
                            ),
                      title: Text(log.title),
                      subtitle: Text(
                        '${log.leaveType.toUpperCase()} • ${log.startDate} to ${log.endDate}'
                        '${log.reason.isEmpty ? '' : '\n${log.reason}'}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(repositoryProvider)
                            .deleteLeaveLog(log.id),
                      ),
                    ),
                  ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddLeaveDialog(context, sem),
        icon: const Icon(Icons.add),
        label: const Text('Add Leave Log'),
      ),
    );
  }

  Future<void> _showAddLeaveDialog(BuildContext context, Semester sem) async {
    final titleCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();
    var leaveType = LeaveType.medical;
    var start = LocalDate.fromDateTime(DateTime.now());
    var end = start;
    String? attachmentPath;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Record Leave'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'e.g. Fever / Hackathon Duty',
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<LeaveType>(
                  initialValue: leaveType,
                  decoration: const InputDecoration(labelText: 'Leave Type'),
                  items: [
                    for (final t in LeaveType.values)
                      DropdownMenuItem(value: t, child: Text(t.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => leaveType = v);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final p = await showDatePicker(
                            context: ctx,
                            initialDate: start.toDateTime(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (p != null) {
                            setLocal(() {
                              start = LocalDate.fromDateTime(p);
                              if (end.isBefore(start)) end = start;
                            });
                          }
                        },
                        child: Text('From: ${start.toIso()}'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final p = await showDatePicker(
                            context: ctx,
                            initialDate: end.toDateTime(),
                            firstDate: start.toDateTime(),
                            lastDate: DateTime(2035),
                          );
                          if (p != null) {
                            setLocal(() => end = LocalDate.fromDateTime(p));
                          }
                        },
                        child: Text('To: ${end.toIso()}'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: reasonCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Reason'),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await ImagePicker()
                            .pickImage(source: ImageSource.gallery);
                        if (picked != null) {
                          final saved = await _persistPhoto(picked);
                          setLocal(() => attachmentPath = saved);
                        }
                      },
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Gallery'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await ImagePicker()
                            .pickImage(source: ImageSource.camera);
                        if (picked != null) {
                          final saved = await _persistPhoto(picked);
                          setLocal(() => attachmentPath = saved);
                        }
                      },
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('Camera'),
                    ),
                  ],
                ),
                if (attachmentPath != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      'Attached: ${p.basename(attachmentPath!)}',
                      style: Theme.of(ctx).textTheme.bodySmall,
                    ),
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
                if (titleCtrl.text.trim().isEmpty) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).addLeaveLog(
            semesterId: sem.id,
            title: titleCtrl.text,
            leaveType: leaveType,
            startDate: start,
            endDate: end,
            reason: reasonCtrl.text,
            attachmentPath: attachmentPath,
          );
    }

    titleCtrl.dispose();
    reasonCtrl.dispose();
  }

  Future<String> _persistPhoto(XFile file) async {
    final appDir = await getApplicationDocumentsDirectory();
    final attachDir = Directory(p.join(appDir.path, 'leave_attachments'));
    if (!await attachDir.exists()) {
      await attachDir.create(recursive: true);
    }
    final dest = p.join(
      attachDir.path,
      '${DateTime.now().millisecondsSinceEpoch}_${p.basename(file.path)}',
    );
    await File(file.path).copy(dest);
    return dest;
  }

  // --- 4. SGPA & CGPA Calculator with Editable Grade Scale ---

  Widget _buildGpaTab(BuildContext context, Semester sem) {
    final scale = ref.watch(gradeScaleProvider).valueOrNull ??
        GradeScaleEntry.defaultTenPointScale;
    final subjectGrades =
        ref.watch(subjectGradesProvider).valueOrNull ?? const [];
    final pastSems = ref.watch(pastSemestersProvider).valueOrNull ?? const [];
    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];

    final sgpa = GradesCalculator.calculateSgpa([
      for (final g in subjectGrades)
        CourseGradeInput(credits: g.credits, gradePoint: g.gradePoint),
    ]);
    final currentCredits =
        subjectGrades.fold<double>(0.0, (sum, g) => sum + g.credits);

    final cgpaRecords = [
      for (final ps in pastSems)
        SemesterGpaRecord(credits: ps.credits, sgpa: ps.sgpa),
      if (currentCredits > 0)
        SemesterGpaRecord(credits: currentCredits, sgpa: sgpa),
    ];
    final cgpa = GradesCalculator.calculateCgpa(cgpaRecords);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Current SGPA'),
                      Text(
                        currentCredits == 0 ? '--' : sgpa.toStringAsFixed(2),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text('${currentCredits.toStringAsFixed(1)} credits'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Cumulative CGPA'),
                      Text(
                        cgpaRecords.isEmpty ? '--' : cgpa.toStringAsFixed(2),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text('${cgpaRecords.length} semester(s)'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: () =>
                    _showAddCourseGradeDialog(context, sem, subjects, scale),
                icon: const Icon(Icons.add),
                label: const Text('Add Course Grade'),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () => _showEditGradeScaleDialog(context, scale),
              icon: const Icon(Icons.tune),
              label: const Text('Grade Scale'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Current Semester (${sem.name})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 6),
        if (subjectGrades.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Add course grades above to compute SGPA.'),
            ),
          )
        else
          for (final g in subjectGrades)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(g.subjectName),
                subtitle: Text('${g.credits} credits • Grade ${g.gradeLetter}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      g.gradePoint.toStringAsFixed(1),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => ref
                          .read(repositoryProvider)
                          .deleteSubjectGrade(g.id),
                    ),
                  ],
                ),
              ),
            ),
        const Divider(height: 24),
        Row(
          children: [
            Text(
              'Previous Semesters',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _showAddPastSemDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Add Past Sem'),
            ),
          ],
        ),
        for (final ps in pastSems)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Text(ps.name),
              subtitle: Text('${ps.credits} credits'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('SGPA ${ps.sgpa.toStringAsFixed(2)}'),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => ref
                        .read(repositoryProvider)
                        .deletePastSemester(ps.id),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _showAddCourseGradeDialog(
    BuildContext context,
    Semester sem,
    List<Subject> subjects,
    List<GradeScaleEntry> scale,
  ) async {
    final nameCtrl = TextEditingController(
      text: subjects.isNotEmpty ? '${subjects.first.code} ${subjects.first.name}' : '',
    );
    final creditsCtrl = TextEditingController(
      text: subjects.isNotEmpty ? '${subjects.first.credits}' : '3.0',
    );
    var selectedEntry = scale.first;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Add Course Grade'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (subjects.isNotEmpty)
                DropdownButtonFormField<int?>(
                  initialValue: subjects.first.id,
                  decoration: const InputDecoration(labelText: 'Quick Pick Subject'),
                  items: [
                    for (final s in subjects)
                      DropdownMenuItem(
                        value: s.id,
                        child: Text('${s.code} • ${s.name}'),
                      ),
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('Custom Course'),
                    ),
                  ],
                  onChanged: (id) {
                    final match = subjects.where((s) => s.id == id).firstOrNull;
                    if (match != null) {
                      nameCtrl.text = '${match.code} ${match.name}';
                      creditsCtrl.text = '${match.credits}';
                    }
                  },
                ),
              const SizedBox(height: 8),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Course Name'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: creditsCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Credits'),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<GradeScaleEntry>(
                initialValue: selectedEntry,
                decoration: const InputDecoration(labelText: 'Grade'),
                items: [
                  for (final e in scale)
                    DropdownMenuItem(
                      value: e,
                      child: Text('${e.letter} (${e.gradePoint})'),
                    ),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => selectedEntry = v);
                },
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
                if (nameCtrl.text.trim().isEmpty) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).addSubjectGrade(
            semesterId: sem.id,
            subjectName: nameCtrl.text,
            credits: double.tryParse(creditsCtrl.text.trim()) ?? 3.0,
            gradeLetter: selectedEntry.letter,
            gradePoint: selectedEntry.gradePoint,
          );
    }

    nameCtrl.dispose();
    creditsCtrl.dispose();
  }

  Future<void> _showAddPastSemDialog(BuildContext context) async {
    final nameCtrl = TextEditingController(text: 'S3');
    final creditsCtrl = TextEditingController(text: '20');
    final sgpaCtrl = TextEditingController(text: '8.5');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Previous Semester'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Semester Name'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: creditsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Total Credits'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: sgpaCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'SGPA'),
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
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).addPastSemester(
            name: nameCtrl.text,
            credits: double.tryParse(creditsCtrl.text.trim()) ?? 20,
            sgpa: double.tryParse(sgpaCtrl.text.trim()) ?? 0,
          );
    }

    nameCtrl.dispose();
    creditsCtrl.dispose();
    sgpaCtrl.dispose();
  }

  Future<void> _showEditGradeScaleDialog(
    BuildContext context,
    List<GradeScaleEntry> current,
  ) async {
    final editable = [
      for (final e in current)
        (
          letter: TextEditingController(text: e.letter),
          point: TextEditingController(text: '${e.gradePoint}'),
          minScore: e.minScore,
        ),
    ];

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Edit Grade Scale'),
          content: SizedBox(
            width: 320,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < editable.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: editable[i].letter,
                              decoration: const InputDecoration(
                                labelText: 'Grade',
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: editable[i].point,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Points',
                                isDense: true,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, size: 20),
                            onPressed: editable.length > 1
                                ? () => setLocal(() => editable.removeAt(i))
                                : null,
                          ),
                        ],
                      ),
                    ),
                  TextButton.icon(
                    onPressed: () => setLocal(() {
                      editable.add((
                        letter: TextEditingController(text: 'G'),
                        point: TextEditingController(text: '5.0'),
                        minScore: 0.0,
                      ));
                    }),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Grade'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save Scale'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final updated = [
        for (final row in editable)
          if (row.letter.text.trim().isNotEmpty)
            GradeScaleEntry(
              letter: row.letter.text.trim(),
              minScore: row.minScore,
              gradePoint: double.tryParse(row.point.text.trim()) ?? 0.0,
            ),
      ];
      await ref.read(repositoryProvider).saveGradeScaleEntries(updated);
    }

    for (final row in editable) {
      row.letter.dispose();
      row.point.dispose();
    }
  }
}
