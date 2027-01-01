import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers.dart';
import '../../data/services/notification_service.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../widgets/session_actions_sheet.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _visibleMonth;
  late LocalDate _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _visibleMonth = DateTime(now.year, now.month, 1);
    _selectedDate = LocalDate.fromDateTime(now);
  }

  @override
  Widget build(BuildContext context) {
    final sem = ref.watch(activeSemesterProvider).valueOrNull;
    if (sem == null) return const SizedBox.shrink();

    final subjects = ref.watch(subjectsProvider).valueOrNull ?? const [];
    final holidays = ref.watch(holidaysProvider).valueOrNull ?? const [];
    final allSessions = ref.watch(sessionsProvider).valueOrNull ?? const [];
    final summaries = ref.watch(semesterSummariesProvider);
    final selectedDaySessions = ref.watch(dayScheduleProvider(_selectedDate));

    final subjById = {for (final s in subjects) s.id: s};
    final summaryBySubjId = {for (final s in summaries) s.subject.id: s};
    final holidayDates = {for (final h in holidays) h.date: h};

    // Group persisted sessions by date for dot indicators.
    final statusesByDate = <String, List<AttendanceStatus>>{};
    for (final s in allSessions) {
      final st = AttendanceStatus.values.firstWhere(
        (e) => e.name == s.status,
        orElse: () => AttendanceStatus.pending,
      );
      if (st.isMarked) {
        statusesByDate.putIfAbsent(s.date, () => []).add(st);
      }
    }

    final firstWeekday = _visibleMonth.weekday; // 1=Mon..7=Sun
    final daysInMonth =
        DateTime(_visibleMonth.year, _visibleMonth.month + 1, 0).day;
    final leadingBlanks = firstWeekday - 1;
    final totalCells = ((leadingBlanks + daysInMonth + 6) ~/ 7) * 7;

    final holidayForSelected = holidayDates[_selectedDate.toIso()];

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => setState(() {
                  _visibleMonth =
                      DateTime(_visibleMonth.year, _visibleMonth.month - 1, 1);
                }),
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Text(
                  DateFormat('MMMM yyyy').format(_visibleMonth),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton(
                onPressed: () => setState(() {
                  _visibleMonth =
                      DateTime(_visibleMonth.year, _visibleMonth.month + 1, 1);
                }),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (final d in const ['M', 'T', 'W', 'T', 'F', 'S', 'S'])
                Expanded(
                  child: Center(
                    child: Text(
                      d,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemCount: totalCells,
            itemBuilder: (context, index) {
              final dayNum = index - leadingBlanks + 1;
              if (dayNum < 1 || dayNum > daysInMonth) {
                return const SizedBox.shrink();
              }
              final date = LocalDate(_visibleMonth.year, _visibleMonth.month, dayNum);
              final iso = date.toIso();
              final isSelected = date == _selectedDate;
              final isHoliday = holidayDates.containsKey(iso);
              final dayStatuses = statusesByDate[iso] ?? const [];

              Color? dotColor;
              if (isHoliday) {
                dotColor = Theme.of(context).colorScheme.tertiary;
              } else if (dayStatuses.isNotEmpty) {
                if (dayStatuses.contains(AttendanceStatus.absent)) {
                  dotColor = Theme.of(context).colorScheme.error;
                } else if (dayStatuses.every((e) => e == AttendanceStatus.present)) {
                  dotColor = Colors.green;
                } else {
                  dotColor = Colors.orange;
                }
              }

              return InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => setState(() => _selectedDate = date),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                    borderRadius: BorderRadius.circular(10),
                    border: isHoliday
                        ? Border.all(
                            color: Theme.of(context).colorScheme.tertiary,
                          )
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$dayNum',
                        style: TextStyle(
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      if (dotColor != null) ...[
                        const SizedBox(height: 2),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: dotColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  DateFormat('EEE, MMM d, yyyy').format(_selectedDate.toDateTime()),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (holidayForSelected == null)
                TextButton.icon(
                  onPressed: () => _declareHolidayDialog(context, sem.id),
                  icon: const Icon(Icons.beach_access_outlined, size: 18),
                  label: const Text('Mark Holiday'),
                )
              else
                TextButton.icon(
                  onPressed: () async {
                    final repo = ref.read(repositoryProvider);
                    await repo.deleteHoliday(holidayForSelected.id);
                    await NotificationService.rescheduleAll(repo);
                  },
                  icon: const Icon(Icons.close, size: 18),
                  label: Text('Holiday: ${holidayForSelected.label}'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (selectedDaySessions.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No classes on this date.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            for (final s in selectedDaySessions)
              SessionCard(
                semesterId: sem.id,
                session: s,
                subject: subjById[s.subjectId],
                summary: summaryBySubjId[s.subjectId],
                allSubjects: subjects,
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
                date: _selectedDate,
                subjects: subjects,
              ),
              icon: const Icon(Icons.add),
              label: const Text('Extra Class'),
            ),
    );
  }

  Future<void> _declareHolidayDialog(BuildContext context, int semId) async {
    final ctrl = TextEditingController(text: 'Holiday');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Declare Holiday (${_selectedDate.toIso()})'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(labelText: 'Holiday Name'),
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
      final repo = ref.read(repositoryProvider);
      await repo.addHolidayRange(
            semesterId: semId,
            start: _selectedDate,
            end: _selectedDate,
            label: ctrl.text,
          );
      await NotificationService.rescheduleAll(repo);
    }
    ctrl.dispose();
  }
}
