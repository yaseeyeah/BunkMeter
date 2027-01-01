import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers.dart';
import '../../domain/calculations/headroom_calculator.dart';
import '../../domain/calculations/projection_engine.dart';
import '../../domain/models/enums.dart';
import '../screens/subject_detail_screen.dart';
import '../screens/timetable_editor_screen.dart';
import '../theme/app_theme.dart';

class SubjectsScreen extends ConsumerWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sem = ref.watch(activeSemesterProvider).valueOrNull;
    if (sem == null) return const SizedBox.shrink();

    final summaries = ref.watch(semesterSummariesProvider);
    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
    final colorById = {for (final s in subjects) s.id: Color(s.colorValue)};
    final brightness = Theme.of(context).brightness;

    var totalAttended = 0;
    var totalHeld = 0;
    var safeCount = 0;
    var warnCount = 0;
    var dangerCount = 0;

    for (final s in summaries) {
      totalAttended += s.headroom.attendedHalfUnits;
      totalHeld += s.headroom.heldHalfUnits;
      switch (s.headroom.health) {
        case HeadroomHealth.safe:
          safeCount++;
        case HeadroomHealth.warning:
          warnCount++;
        case HeadroomHealth.belowMinimum:
        case HeadroomHealth.unreachable:
          dangerCount++;
        case HeadroomHealth.noClasses:
          break;
      }
    }

    final overallPct = totalHeld == 0 ? 0.0 : (totalAttended * 100.0) / totalHeld;

    return Scaffold(
      body: summaries.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.menu_book_outlined,
                      size: 56,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No subjects yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Add subjects or import a Markdown timetable to track headroom.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const TimetableEditorScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Timetable'),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overall Attendance',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                totalHeld == 0
                                    ? 'No classes held'
                                    : '${overallPct.toStringAsFixed(1)}%',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              if (totalHeld > 0)
                                Text(
                                  '${_fmtUnits(totalAttended)} / ${_fmtUnits(totalHeld)} hours',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            _MiniLegend(
                              color: AppTheme.healthColor(
                                HeadroomHealth.safe,
                                brightness,
                              ),
                              label: '$safeCount Safe',
                            ),
                            _MiniLegend(
                              color: AppTheme.healthColor(
                                HeadroomHealth.warning,
                                brightness,
                              ),
                              label: '$warnCount Warning',
                            ),
                            _MiniLegend(
                              color: AppTheme.healthColor(
                                HeadroomHealth.belowMinimum,
                                brightness,
                              ),
                              label: '$dangerCount Below min',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                for (final item in summaries)
                  _SubjectSummaryCard(
                    summary: item,
                    accentColor: colorById[item.subject.id] ??
                        Theme.of(context).colorScheme.primary,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SubjectDetailScreen(
                          subjectId: item.subject.id,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
      floatingActionButton: summaries.isEmpty
          ? null
          : FloatingActionButton.small(
              tooltip: 'Edit subjects & slots',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TimetableEditorScreen(),
                ),
              ),
              child: const Icon(Icons.edit_outlined),
            ),
    );
  }

  static String _fmtUnits(int halfUnits) {
    if (halfUnits % 2 == 0) return '${halfUnits ~/ 2}';
    return (halfUnits / 2.0).toStringAsFixed(1);
  }
}

class _MiniLegend extends StatelessWidget {
  const _MiniLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _SubjectSummaryCard extends StatelessWidget {
  const _SubjectSummaryCard({
    required this.summary,
    required this.accentColor,
    required this.onTap,
  });

  final SubjectAttendanceSummary summary;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hr = summary.headroom;
    final brightness = Theme.of(context).brightness;
    final statusColor = AppTheme.healthColor(hr.health, brightness);
    final statusLabel = switch (hr.health) {
      HeadroomHealth.safe => 'Safe',
      HeadroomHealth.warning =>
        hr.canSkipSessions == 1 ? '1 Skip Left' : 'At Limit',
      HeadroomHealth.belowMinimum => 'Below Min',
      HeadroomHealth.unreachable => 'Unreachable',
      HeadroomHealth.noClasses => 'No Data',
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${summary.subject.code} • ${summary.subject.name}',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: statusColor.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    hr.heldHalfUnits == 0
                        ? '--'
                        : '${hr.percentage.toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                  ),
                  const SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(
                      'Target ${HeadroomCalculator.formatPercent(hr.minBps)} • ${SubjectsScreen._fmtUnits(hr.attendedHalfUnits)}/${SubjectsScreen._fmtUnits(hr.heldHalfUnits)}h',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  minHeight: 8,
                  value: hr.heldHalfUnits == 0
                      ? 0
                      : (hr.percentage / 100.0).clamp(0.0, 1.0),
                  color: statusColor,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      hr.summaryText,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                  if (summary.remainingScheduledSessions > 0)
                    Text(
                      'Best ${summary.bestPossiblePercent.toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
