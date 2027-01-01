import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers.dart';
import '../../data/repositories/attendance_repository.dart';
import '../../domain/calculations/grades_calculator.dart';
import '../../domain/calculations/headroom_calculator.dart';
import '../../domain/models/enums.dart';
import '../theme/app_theme.dart';

class SubjectDetailScreen extends ConsumerWidget {
  const SubjectDetailScreen({super.key, required this.subjectId});

  final int subjectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaries = ref.watch(semesterSummariesProvider);
    final summary =
        summaries.where((s) => s.subject.id == subjectId).firstOrNull;
    final settings = ref.watch(settingsProvider).valueOrNull;
    final allSessions = ref.watch(sessionsProvider).valueOrNull ?? const [];
    final internals =
        ref.watch(internalMarksProvider(subjectId)).valueOrNull ?? const [];

    if (summary == null || settings == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Subject Details')),
        body: const Center(child: Text('Subject not found.')),
      );
    }

    final subj = summary.subject;
    final hr = summary.headroom;
    final brightness = Theme.of(context).brightness;
    final healthColor = AppTheme.healthColor(hr.health, brightness);
    final policy = AttendanceRepository.toAttendancePolicy(settings);

    final subjectSessions = allSessions
        .where((s) => s.subjectId == subjectId)
        .toList()
      ..sort((a, b) {
        final cmp = a.date.compareTo(b.date);
        return cmp != 0 ? cmp : a.startMinutes.compareTo(b.startMinutes);
      });

    // Build cumulative attendance % series for trend chart.
    final trendPoints = <double>[];
    var cumAtt = subj.priorAttendedHalfUnits;
    var cumHeld = subj.priorHeldHalfUnits;
    if (cumHeld > 0) {
      trendPoints.add((cumAtt * 100.0) / cumHeld);
    }
    for (final rec in subjectSessions) {
      final st = AttendanceStatus.values.firstWhere(
        (e) => e.name == rec.status,
        orElse: () => AttendanceStatus.pending,
      );
      final units = rec.unitsOverride ?? subj.sessionUnits;
      final c = policy.evaluate(st, units);
      if (c.heldHalfUnits > 0) {
        cumAtt += c.attendedHalfUnits;
        cumHeld += c.heldHalfUnits;
        trendPoints.add((cumAtt * 100.0) / cumHeld);
      }
    }

    final internalSummary = GradesCalculator.calculateInternals([
      for (final m in internals)
        InternalAssessmentInput(
          obtainedMarks: m.obtainedMarks,
          maxMarks: m.maxMarks,
          weightPercent: m.weightPercent,
        ),
    ]);

    return Scaffold(
      appBar: AppBar(
        title: Text('${subj.code} • ${subj.name}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!summary.isTargetReachable)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Icon(
                  Icons.warning_rounded,
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
                title: Text(
                  'Minimum Target Unreachable',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
                subtitle: Text(
                  'Even attending all ${summary.remainingScheduledSessions} remaining classes gives at most ${summary.bestPossiblePercent.toStringAsFixed(1)}% (target ${HeadroomCalculator.formatPercent(hr.minBps)}).',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        hr.heldHalfUnits == 0
                            ? '--'
                            : '${hr.percentage.toStringAsFixed(1)}%',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: healthColor,
                            ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              hr.summaryText,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: healthColor,
                              ),
                            ),
                            Text(
                              '${subj.type.label} • ${subj.sessionUnits}h/session • Min ${HeadroomCalculator.formatPercent(hr.minBps)}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            if (subj.faculty.isNotEmpty)
                              Text(
                                'Faculty: ${subj.faculty}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Semester Projection',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _ProjectionStat(
                          label: 'Best Possible',
                          value: summary.remainingScheduledSessions == 0 &&
                                  hr.heldHalfUnits == 0
                              ? '--'
                              : '${summary.bestPossiblePercent.toStringAsFixed(1)}%',
                          subtitle: 'Attend all remaining',
                        ),
                      ),
                      Expanded(
                        child: _ProjectionStat(
                          label: 'Worst Possible',
                          value: summary.remainingScheduledSessions == 0 &&
                                  hr.heldHalfUnits == 0
                              ? '--'
                              : '${summary.worstPossiblePercent.toStringAsFixed(1)}%',
                          subtitle: 'Miss all remaining',
                        ),
                      ),
                      Expanded(
                        child: _ProjectionStat(
                          label: 'Remaining',
                          value: '${summary.remainingScheduledSessions}',
                          subtitle: 'Classes left',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Attendance Trend',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  if (trendPoints.length < 2)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        'Mark at least 2 classes to see your attendance trend chart.',
                      ),
                    )
                  else
                    SizedBox(
                      height: 160,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _TrendChartPainter(
                          points: trendPoints,
                          targetPercent: hr.minPercent,
                          lineColor: healthColor,
                          gridColor:
                              Theme.of(context).colorScheme.outlineVariant,
                          targetColor: Theme.of(context).colorScheme.error,
                          textColor: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Internal Marks',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      if (internals.isNotEmpty)
                        Chip(
                          label: Text(
                            '${internalSummary.weightedObtained.toStringAsFixed(1)} / ${internalSummary.totalWeight.toStringAsFixed(0)} (${internalSummary.percentage.toStringAsFixed(1)}%)',
                          ),
                        ),
                      IconButton(
                        tooltip: 'Add assessment',
                        onPressed: () => _showAddInternalDialog(context, ref),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                  if (internals.isEmpty)
                    const Text(
                      'Track quizzes, mid-sems, and lab evaluations here.',
                    )
                  else
                    for (final m in internals)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(m.title),
                        subtitle: Text(
                          '${m.obtainedMarks} / ${m.maxMarks} • Weight ${m.weightPercent}%',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, size: 20),
                          onPressed: () => ref
                              .read(repositoryProvider)
                              .deleteInternalMark(m.id),
                        ),
                      ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Session History (${subjectSessions.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (subjectSessions.isEmpty)
                    const Text('No recorded sessions yet.')
                  else
                    for (final rec in subjectSessions.reversed.take(30))
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text('${rec.date} • ${rec.status.toUpperCase()}'),
                        subtitle: rec.note == null ? null : Text(rec.note!),
                        trailing: rec.room.isEmpty ? null : Text(rec.room),
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddInternalDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final titleCtrl = TextEditingController();
    final obtainedCtrl = TextEditingController();
    final maxCtrl = TextEditingController(text: '20');
    final weightCtrl = TextEditingController(text: '20');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Internal Assessment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g. Midterm 1 / Quiz 1',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: obtainedCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Obtained Marks'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: maxCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Max Marks'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: weightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Weight %'),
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
              if (titleCtrl.text.trim().isEmpty) return;
              Navigator.pop(ctx, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (ok == true) {
      await ref.read(repositoryProvider).addInternalMark(
            subjectId: subjectId,
            title: titleCtrl.text,
            obtainedMarks: double.tryParse(obtainedCtrl.text.trim()) ?? 0,
            maxMarks: double.tryParse(maxCtrl.text.trim()) ?? 20,
            weightPercent: double.tryParse(weightCtrl.text.trim()) ?? 20,
          );
    }

    titleCtrl.dispose();
    obtainedCtrl.dispose();
    maxCtrl.dispose();
    weightCtrl.dispose();
  }
}

class _ProjectionStat extends StatelessWidget {
  const _ProjectionStat({
    required this.label,
    required this.value,
    required this.subtitle,
  });

  final String label;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _TrendChartPainter extends CustomPainter {
  _TrendChartPainter({
    required this.points,
    required this.targetPercent,
    required this.lineColor,
    required this.gridColor,
    required this.targetColor,
    required this.textColor,
  });

  final List<double> points;
  final double targetPercent;
  final Color lineColor;
  final Color gridColor;
  final Color targetColor;
  final Color textColor;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 36.0;
    const rightPad = 12.0;
    const topPad = 12.0;
    const bottomPad = 18.0;

    final chartW = math.max(10.0, size.width - leftPad - rightPad);
    final chartH = math.max(10.0, size.height - topPad - bottomPad);

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (final pct in [0, 50, 100]) {
      final y = topPad + chartH * (1 - pct / 100.0);
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(leftPad + chartW, y),
        gridPaint,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: '$pct%',
          style: TextStyle(color: textColor.withValues(alpha: 0.7), fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(2, y - tp.height / 2));
    }

    // Target line.
    final targetY = topPad + chartH * (1 - targetPercent / 100.0);
    final targetPaint = Paint()
      ..color = targetColor.withValues(alpha: 0.8)
      ..strokeWidth = 1.5;
    for (double x = leftPad; x < leftPad + chartW; x += 8) {
      canvas.drawLine(
        Offset(x, targetY),
        Offset(math.min(x + 4, leftPad + chartW), targetY),
        targetPaint,
      );
    }

    // Trend path.
    final path = Path();
    final dotPaint = Paint()..color = lineColor;
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2.6
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < points.length; i++) {
      final x = leftPad +
          (points.length == 1 ? chartW / 2 : (chartW * i) / (points.length - 1));
      final y = topPad + chartH * (1 - points[i].clamp(0, 100) / 100.0);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      canvas.drawCircle(Offset(x, y), 3.2, dotPaint);
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _TrendChartPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.targetPercent != targetPercent;
  }
}
