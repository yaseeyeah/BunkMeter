import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../application/providers.dart';
import '../../data/db/app_database.dart';
import '../../data/services/export_backup_service.dart';
import '../../data/services/home_widget_service.dart';
import '../../data/services/notification_service.dart';
import '../../domain/calculations/headroom_calculator.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import 'onboarding_screen.dart';
import 'timetable_editor_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  NotificationDiagnostics? _diagnostics;

  @override
  void initState() {
    super.initState();
    _refreshDiagnostics();
  }

  Future<void> _refreshDiagnostics() async {
    final diag = await NotificationService.checkDiagnostics();
    if (mounted) setState(() => _diagnostics = diag);
  }

  @override
  Widget build(BuildContext context) {
    final sem = ref.watch(activeSemesterProvider).valueOrNull;
    final settings = ref.watch(settingsProvider).valueOrNull;
    final holidays = ref.watch(holidaysProvider).valueOrNull ?? const [];

    if (settings == null) return const SizedBox.shrink();

    final repo = ref.read(repositoryProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        if (sem != null) ...[
          _SectionTitle('Semester & Timetable'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.school_outlined),
                  title: Text('Active Semester: ${sem.name}'),
                  subtitle: Text(
                    '${sem.startDate} → ${sem.endDate} • Global min ${HeadroomCalculator.formatPercent(sem.defaultMinBps)}',
                  ),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _editSemesterDialog(context, sem),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.edit_calendar_outlined),
                  title: const Text('Timetable Editor & Markdown'),
                  subtitle: const Text(
                    'Edit subjects/slots, import or export Markdown',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const TimetableEditorScreen(),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.beach_access_outlined),
                  title: Text('Holidays (${holidays.length})'),
                  subtitle: const Text('Manage non-working dates'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showHolidaysDialog(context, sem.id, holidays),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.add_circle_outline),
                  title: const Text('Start New Semester Setup'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const OnboardingScreen(isModal: true),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        _SectionTitle('Attendance Counting Rules'),
        Card(
          child: Column(
            children: [
              ListTile(
                title: const Text('Late'),
                subtitle: Text(
                  LatePolicy.values
                      .firstWhere(
                        (e) => e.name == settings.latePolicy,
                        orElse: () => LatePolicy.present,
                      )
                      .label,
                ),
                trailing: DropdownButton<String>(
                  value: settings.latePolicy,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final p in LatePolicy.values)
                      DropdownMenuItem(value: p.name, child: Text(p.name)),
                  ],
                  onChanged: (v) async {
                    if (v == null) return;
                    await repo.updateSettings(
                      AppSettingsTableCompanion(latePolicy: Value(v)),
                    );
                  },
                ),
              ),
              const Divider(height: 1),
              ListTile(
                title: const Text('Duty Leave'),
                subtitle: Text(
                  ExcusedLeavePolicy.values
                      .firstWhere(
                        (e) => e.name == settings.dutyLeavePolicy,
                        orElse: () => ExcusedLeavePolicy.present,
                      )
                      .label,
                ),
                trailing: DropdownButton<String>(
                  value: settings.dutyLeavePolicy,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final p in ExcusedLeavePolicy.values)
                      DropdownMenuItem(value: p.name, child: Text(p.name)),
                  ],
                  onChanged: (v) async {
                    if (v == null) return;
                    await repo.updateSettings(
                      AppSettingsTableCompanion(dutyLeavePolicy: Value(v)),
                    );
                  },
                ),
              ),
              const Divider(height: 1),
              ListTile(
                title: const Text('Medical Leave'),
                subtitle: Text(
                  ExcusedLeavePolicy.values
                      .firstWhere(
                        (e) => e.name == settings.medicalLeavePolicy,
                        orElse: () => ExcusedLeavePolicy.excused,
                      )
                      .label,
                ),
                trailing: DropdownButton<String>(
                  value: settings.medicalLeavePolicy,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final p in ExcusedLeavePolicy.values)
                      DropdownMenuItem(value: p.name, child: Text(p.name)),
                  ],
                  onChanged: (v) async {
                    if (v == null) return;
                    await repo.updateSettings(
                      AppSettingsTableCompanion(medicalLeavePolicy: Value(v)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _SectionTitle('Alerts, Reminders & Permissions'),
        Card(
          child: Column(
            children: [
              ListTile(
                title: const Text('Before-class reminder'),
                subtitle: Text(
                  settings.preClassReminderMinutes == 0
                      ? 'Disabled'
                      : '${settings.preClassReminderMinutes} minutes before start',
                ),
                trailing: DropdownButton<int>(
                  value: settings.preClassReminderMinutes,
                  underline: const SizedBox.shrink(),
                  items: const [
                    DropdownMenuItem(value: 0, child: Text('Off')),
                    DropdownMenuItem(value: 5, child: Text('5 min')),
                    DropdownMenuItem(value: 10, child: Text('10 min')),
                    DropdownMenuItem(value: 15, child: Text('15 min')),
                    DropdownMenuItem(value: 30, child: Text('30 min')),
                  ],
                  onChanged: (v) async {
                    if (v == null) return;
                    await repo.updateSettings(
                      AppSettingsTableCompanion(
                        preClassReminderMinutes: Value(v),
                      ),
                    );
                    await NotificationService.rescheduleAll(repo);
                  },
                ),
              ),
              SwitchListTile(
                title: const Text('Post-class "Did you attend?" prompt'),
                value: settings.postClassPromptEnabled,
                onChanged: (v) async {
                  await repo.updateSettings(
                    AppSettingsTableCompanion(postClassPromptEnabled: Value(v)),
                  );
                  await NotificationService.rescheduleAll(repo);
                },
              ),
              SwitchListTile(
                title: const Text('Evening summary of tomorrow'),
                subtitle: Text(
                  'At ${(settings.eveningSummaryMinutes ~/ 60).toString().padLeft(2, '0')}:${(settings.eveningSummaryMinutes % 60).toString().padLeft(2, '0')}',
                ),
                value: settings.eveningSummaryEnabled,
                onChanged: (v) async {
                  await repo.updateSettings(
                    AppSettingsTableCompanion(eveningSummaryEnabled: Value(v)),
                  );
                  await NotificationService.rescheduleAll(repo);
                },
              ),
              SwitchListTile(
                title: const Text('Critical alert when below minimum'),
                value: settings.criticalAlertEnabled,
                onChanged: (v) => repo.updateSettings(
                  AppSettingsTableCompanion(criticalAlertEnabled: Value(v)),
                ),
              ),
              SwitchListTile(
                title: const Text('Warning when 1 skip remains'),
                value: settings.lowHeadroomWarningEnabled,
                onChanged: (v) => repo.updateSettings(
                  AppSettingsTableCompanion(
                    lowHeadroomWarningEnabled: Value(v),
                  ),
                ),
              ),
              if (_diagnostics != null) ...[
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    _diagnostics!.notificationsGranted &&
                            _diagnostics!.exactAlarmsGranted
                        ? Icons.verified_user_outlined
                        : Icons.notification_important_outlined,
                  ),
                  title: const Text('Android Reminder Permissions'),
                  subtitle: Text(
                    'Notifications: ${_diagnostics!.notificationsGranted ? 'OK' : 'Needed'} • '
                    'Exact Alarms: ${_diagnostics!.exactAlarmsGranted ? 'OK' : 'Needed'} • '
                    'Battery Unrestricted: ${_diagnostics!.batteryOptimizationIgnored ? 'OK' : 'Restricted'}',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: () async {
                          await NotificationService.requestAllPermissions();
                          await _refreshDiagnostics();
                        },
                        child: const Text('Grant Alarms & Notifs'),
                      ),
                      OutlinedButton(
                        onPressed: () async {
                          await NotificationService.requestBatteryExemption();
                          await _refreshDiagnostics();
                        },
                        child: const Text('Ignore Battery Opt.'),
                      ),
                      FilledButton.tonal(
                        onPressed: () async {
                          await NotificationService.showTestNotification();
                          await NotificationService.rescheduleAll(repo);
                          await HomeWidgetService.syncFromRepo(repo);
                        },
                        child: const Text('Test & Reschedule'),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        _SectionTitle('Reports & Backup'),
        Card(
          child: Column(
            children: [
              if (sem != null) ...[
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: const Text('PDF Attendance Report'),
                  subtitle: const Text('Preview, print, or share PDF summary'),
                  onTap: () async {
                    final bytes = await ExportBackupService.generatePdfReport(
                      repo: repo,
                      semesterId: sem.id,
                    );
                    await Printing.layoutPdf(onLayout: (_) async => bytes);
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.table_chart_outlined),
                  title: const Text('Export CSV Report'),
                  onTap: () async {
                    final csv = await ExportBackupService.generateCsvReport(
                      repo: repo,
                      semesterId: sem.id,
                    );
                    final dir = await getTemporaryDirectory();
                    final file = File(
                      p.join(dir.path, '${sem.name}_attendance.csv'),
                    );
                    await file.writeAsString(csv);
                    await Share.shareXFiles([XFile(file.path)]);
                  },
                ),
                const Divider(height: 1),
              ],
              ListTile(
                leading: const Icon(Icons.backup_outlined),
                title: const Text('Create Backup File (.zip)'),
                subtitle: const Text(
                  'Exports all semesters, attendance, marks, and leave photos',
                ),
                onTap: () async {
                  final zip = await ExportBackupService.createBackupZip(
                    ref.read(databaseProvider),
                  );
                  await Share.shareXFiles([XFile(zip.path)]);
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.restore_outlined),
                title: const Text('Restore from Backup'),
                onTap: () async {
                  final picked = await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: const ['zip', 'json'],
                    withData: true,
                  );
                  if (picked == null || picked.files.isEmpty) return;
                  final f = picked.files.first;
                  final bytes = f.bytes ??
                      (f.path != null
                          ? await File(f.path!).readAsBytes()
                          : null);
                  if (bytes == null) return;
                  await ExportBackupService.restoreFromBytes(
                    ref.read(databaseProvider),
                    bytes,
                  );
                  await NotificationService.rescheduleAll(repo);
                  await HomeWidgetService.syncFromRepo(repo);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Backup restored successfully')),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _SectionTitle('Appearance'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'system', label: Text('System')),
                ButtonSegment(value: 'light', label: Text('Light')),
                ButtonSegment(value: 'dark', label: Text('Dark')),
              ],
              selected: {settings.themeMode},
              onSelectionChanged: (s) => repo.updateSettings(
                AppSettingsTableCompanion(themeMode: Value(s.first)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _editSemesterDialog(BuildContext context, Semester sem) async {
    final nameCtrl = TextEditingController(text: sem.name);
    var start = LocalDate.parse(sem.startDate);
    var end = LocalDate.parse(sem.endDate);
    var minPct = (sem.defaultMinBps / 100).round();
    var mask = sem.workingDaysMask;

    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Edit Semester'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Semester Name'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final dt = await showDatePicker(
                            context: ctx,
                            initialDate: start.toDateTime(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (dt != null) {
                            setLocal(() => start = LocalDate.fromDateTime(dt));
                          }
                        },
                        child: Text('Start: ${start.toIso()}'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final dt = await showDatePicker(
                            context: ctx,
                            initialDate: end.toDateTime(),
                            firstDate: start.toDateTime(),
                            lastDate: DateTime(2035),
                          );
                          if (dt != null) {
                            setLocal(() => end = LocalDate.fromDateTime(dt));
                          }
                        },
                        child: Text('End: ${end.toIso()}'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text('Global Minimum: $minPct%'),
                Slider(
                  value: minPct.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 20,
                  onChanged: (v) => setLocal(() => minPct = v.round()),
                ),
                Wrap(
                  spacing: 6,
                  children: [
                    for (var d = 1; d <= 7; d++)
                      FilterChip(
                        label: Text(days[d - 1]),
                        selected: (mask & (1 << (d - 1))) != 0,
                        onSelected: (sel) => setLocal(() {
                          if (sel) {
                            mask |= 1 << (d - 1);
                          } else if ((mask & ~(1 << (d - 1))) != 0) {
                            mask &= ~(1 << (d - 1));
                          }
                        }),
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
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).updateSemester(
            semesterId: sem.id,
            name: nameCtrl.text.trim(),
            startDate: start,
            endDate: end,
            defaultMinBps: minPct * 100,
            workingDaysMask: mask,
          );
      await NotificationService.rescheduleAll(ref.read(repositoryProvider));
    }
    nameCtrl.dispose();
  }

  Future<void> _showHolidaysDialog(
    BuildContext context,
    int semId,
    List<Holiday> holidays,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Declared Holidays'),
        content: SizedBox(
          width: 320,
          child: holidays.isEmpty
              ? const Text('No holidays declared.')
              : ListView(
                  shrinkWrap: true,
                  children: [
                    for (final h in holidays)
                      ListTile(
                        dense: true,
                        title: Text(h.label),
                        subtitle: Text(h.date),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await ref
                                .read(repositoryProvider)
                                .deleteHoliday(h.id);
                            if (ctx.mounted) Navigator.pop(ctx);
                          },
                        ),
                      ),
                  ],
                ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final dt = await showDatePicker(
                context: ctx,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (dt == null) return;
              final d = LocalDate.fromDateTime(dt);
              await ref.read(repositoryProvider).addHolidayRange(
                    semesterId: semId,
                    start: d,
                    end: d,
                    label: 'Holiday',
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Add Date'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
