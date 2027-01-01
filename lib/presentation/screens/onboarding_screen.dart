import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers.dart';
import '../../data/services/home_widget_service.dart';
import '../../data/services/notification_service.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/schedule_models.dart';
import '../../domain/parsers/markdown_timetable_parser.dart';
import '../widgets/markdown_timetable_sheet.dart';

class _DraftSubject {
  _DraftSubject({
    required this.code,
    required this.name,
    required this.type,
    required this.faculty,
    required this.minBps,
    this.sessionUnits = 1,
  });

  String code;
  String name;
  SubjectType type;
  String faculty;
  int minBps;
  int sessionUnits;
  int priorAttendedSessions = 0;
  int priorHeldSessions = 0;
}

class _DraftSlot {
  _DraftSlot({
    required this.dayOfWeek,
    required this.startMinutes,
    required this.endMinutes,
    required this.subjectCode,
    required this.room,
  });

  int dayOfWeek;
  int startMinutes;
  int endMinutes;
  String subjectCode;
  String room;
}

/// First-run setup wizard (also usable to create a new semester from Settings).
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, this.isModal = false});

  final bool isModal;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;
  bool _saving = false;

  // Step 1: Semester basics.
  final _nameCtrl = TextEditingController(text: 'S4');
  LocalDate _startDate = LocalDate(2027, 1, 4);
  LocalDate _endDate = LocalDate(2027, 5, 15);
  int _defaultMinPercent = 75;
  final Set<int> _workingDays = {
    DateTime.monday,
    DateTime.tuesday,
    DateTime.wednesday,
    DateTime.thursday,
    DateTime.friday,
  };

  // Step 2: Holidays.
  final List<({LocalDate date, String label})> _holidays = [];

  // Step 3: Timetable mode (markdown vs manual).
  bool _useMarkdownMode = true;
  final List<_DraftSubject> _subjects = [];
  final List<_DraftSlot> _slots = [];

  static const _dayShort = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate({
    required LocalDate initial,
    required void Function(LocalDate picked) onPicked,
  }) async {
    final dt = await showDatePicker(
      context: context,
      initialDate: initial.toDateTime(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (dt != null) {
      setState(() => onPicked(LocalDate.fromDateTime(dt)));
    }
  }

  void _applyParsedToDraft(ParsedTimetable parsed) {
    setState(() {
      if (parsed.semesterName.isNotEmpty) {
        _nameCtrl.text = parsed.semesterName;
      }
      if (parsed.startDate != null) {
        _startDate = parsed.startDate!;
      }
      if (parsed.endDate != null) {
        _endDate = parsed.endDate!;
      }
      _defaultMinPercent = (parsed.defaultMinBps / 100).round();

      _workingDays.clear();
      for (var d = 1; d <= 7; d++) {
        if ((parsed.workingDaysMask & (1 << (d - 1))) != 0) {
          _workingDays.add(d);
        }
      }

      _subjects
        ..clear()
        ..addAll(
          parsed.subjects.map(
            (s) => _DraftSubject(
              code: s.code,
              name: s.name,
              type: s.type,
              faculty: s.faculty,
              minBps: s.minBps,
              sessionUnits: s.sessionUnits,
            ),
          ),
        );

      _slots
        ..clear()
        ..addAll(
          parsed.slots.map(
            (sl) => _DraftSlot(
              dayOfWeek: sl.dayOfWeek,
              startMinutes: sl.startMinutes,
              endMinutes: sl.endMinutes,
              subjectCode: sl.subjectCode,
              room: sl.room,
            ),
          ),
        );

      _step = 3; // Advance straight to session hours & mid-semester counts.
    });
  }

  Future<void> _showAddHolidayDialog() async {
    var start = _startDate;
    var end = _startDate;
    final labelCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Add Holiday'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: labelCtrl,
                decoration: const InputDecoration(
                  labelText: 'Holiday Name',
                  hintText: 'e.g. Republic Day / Break',
                ),
              ),
              const SizedBox(height: 12),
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
                          setLocal(() {
                            start = LocalDate.fromDateTime(dt);
                            if (end.isBefore(start)) end = start;
                          });
                        }
                      },
                      child: Text('From: ${start.toIso()}'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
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
                      child: Text('To: ${end.toIso()}'),
                    ),
                  ),
                ],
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
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final label = labelCtrl.text.trim().isEmpty
          ? 'Holiday'
          : labelCtrl.text.trim();
      setState(() {
        var cursor = start;
        while (!cursor.isAfter(end)) {
          _holidays.removeWhere((h) => h.date == cursor);
          _holidays.add((date: cursor, label: label));
          cursor = cursor.addDays(1);
        }
        _holidays.sort((a, b) => a.date.compareTo(b.date));
      });
    }
    labelCtrl.dispose();
  }

  Future<void> _showAddManualSubjectDialog() async {
    final codeCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final facultyCtrl = TextEditingController();
    var type = SubjectType.theory;
    var units = 1;
    var minPercent = _defaultMinPercent;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Add Subject'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Subject Code',
                    hintText: 'e.g. MA201',
                  ),
                  textCapitalization: TextCapitalization.characters,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Subject Name',
                    hintText: 'e.g. Mathematics',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<SubjectType>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: [
                    for (final t in SubjectType.values)
                      DropdownMenuItem(value: t, child: Text(t.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setLocal(() {
                        type = v;
                        if (v == SubjectType.lab && units == 1) units = 2;
                      });
                    }
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: facultyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Faculty (optional)',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text('Hours / session:'),
                    const Spacer(),
                    IconButton(
                      onPressed:
                          units > 1 ? () => setLocal(() => units--) : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$units', style: const TextStyle(fontSize: 16)),
                    IconButton(
                      onPressed:
                          units < 6 ? () => setLocal(() => units++) : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text('Minimum: $minPercent%'),
                    Expanded(
                      child: Slider(
                        value: minPercent.toDouble(),
                        min: 0,
                        max: 100,
                        divisions: 20,
                        onChanged: (v) =>
                            setLocal(() => minPercent = v.round()),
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
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      setState(() {
        _subjects.add(
          _DraftSubject(
            code: codeCtrl.text.trim(),
            name: nameCtrl.text.trim(),
            type: type,
            faculty: facultyCtrl.text.trim(),
            minBps: minPercent * 100,
            sessionUnits: units,
          ),
        );
      });
    }
    codeCtrl.dispose();
    nameCtrl.dispose();
    facultyCtrl.dispose();
  }

  Future<void> _showAddManualSlotDialog() async {
    if (_subjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one subject first.')),
      );
      return;
    }

    var selectedCode = _subjects.first.code;
    var dayOfWeek = DateTime.monday;
    var startTime = const TimeOfDay(hour: 9, minute: 0);
    var endTime = const TimeOfDay(hour: 10, minute: 0);
    final roomCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Add Weekly Class'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedCode,
                  decoration: const InputDecoration(labelText: 'Subject'),
                  items: [
                    for (final s in _subjects)
                      DropdownMenuItem(
                        value: s.code,
                        child: Text('${s.code} • ${s.name}'),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => selectedCode = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  initialValue: dayOfWeek,
                  decoration: const InputDecoration(labelText: 'Day'),
                  items: [
                    for (var d = 1; d <= 7; d++)
                      DropdownMenuItem(
                        value: d,
                        child: Text(_dayShort[d - 1]),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => dayOfWeek = v);
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final picked = await showTimePicker(
                            context: ctx,
                            initialTime: startTime,
                          );
                          if (picked != null) setLocal(() => startTime = picked);
                        },
                        child: Text('Start: ${startTime.format(ctx)}'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final picked = await showTimePicker(
                            context: ctx,
                            initialTime: endTime,
                          );
                          if (picked != null) setLocal(() => endTime = picked);
                        },
                        child: Text('End: ${endTime.format(ctx)}'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: roomCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Room (optional)',
                    hintText: 'e.g. R12',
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
                final sMin = startTime.hour * 60 + startTime.minute;
                final eMin = endTime.hour * 60 + endTime.minute;
                if (eMin <= sMin) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      setState(() {
        _slots.add(
          _DraftSlot(
            dayOfWeek: dayOfWeek,
            startMinutes: startTime.hour * 60 + startTime.minute,
            endMinutes: endTime.hour * 60 + endTime.minute,
            subjectCode: selectedCode,
            room: roomCtrl.text.trim(),
          ),
        );
      });
    }
    roomCtrl.dispose();
  }

  Future<void> _finishSetup() async {
    if (_saving) return;
    final semName =
        _nameCtrl.text.trim().isEmpty ? 'Current' : _nameCtrl.text.trim();
    if (_endDate.isBefore(_startDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End date must be on or after start date.')),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = ref.read(repositoryProvider);
      final mask = SemesterConfig.maskFromWeekdays(_workingDays);

      final parsed = ParsedTimetable(
        semesterName: semName,
        startDate: _startDate,
        endDate: _endDate,
        defaultMinBps: _defaultMinPercent * 100,
        workingDaysMask: mask == 0 ? SemesterConfig.monToFriMask : mask,
        subjects: _subjects
            .map(
              (s) => ParsedSubject(
                code: s.code,
                name: s.name,
                type: s.type,
                faculty: s.faculty,
                minBps: s.minBps,
                sessionUnits: s.sessionUnits,
              ),
            )
            .toList(),
        slots: _slots
            .map(
              (sl) => ParsedSlot(
                dayOfWeek: sl.dayOfWeek,
                startMinutes: sl.startMinutes,
                endMinutes: sl.endMinutes,
                subjectCode: sl.subjectCode,
                room: sl.room,
              ),
            )
            .toList(),
        issues: const [],
      );

      final priorByCode = {
        for (final s in _subjects)
          s.code: (
            priorAttendedHalf: s.priorAttendedSessions * s.sessionUnits * 2,
            priorHeldHalf: s.priorHeldSessions * s.sessionUnits * 2,
          ),
      };

      await repo.createSemesterFromParsed(
        parsed: parsed,
        priorByCode: priorByCode,
        holidays: _holidays,
        workingDaysMaskOverride: mask == 0 ? SemesterConfig.monToFriMask : mask,
      );
      await NotificationService.rescheduleAll(repo);
      await HomeWidgetService.syncFromRepo(repo);

      if (mounted && widget.isModal) {
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      Step(
        title: const Text('Semester & Attendance Goal'),
        isActive: _step >= 0,
        state: _step > 0 ? StepState.complete : StepState.indexed,
        content: _buildStep1(context),
      ),
      Step(
        title: const Text('Holidays'),
        isActive: _step >= 1,
        state: _step > 1 ? StepState.complete : StepState.indexed,
        content: _buildStep2(context),
      ),
      Step(
        title: const Text('Timetable'),
        isActive: _step >= 2,
        state: _step > 2 ? StepState.complete : StepState.indexed,
        content: _buildStep3(context),
      ),
      Step(
        title: const Text('Session Hours & Past Counts'),
        isActive: _step >= 3,
        content: _buildStep4(context),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Semester Setup'),
        actions: [
          if (_step < 2)
            TextButton(
              onPressed: () => setState(() => _step = 2),
              child: const Text('Import Markdown'),
            ),
        ],
      ),
      body: Stepper(
        currentStep: _step,
        onStepTapped: (i) => setState(() => _step = i),
        onStepContinue: () {
          if (_step < steps.length - 1) {
            setState(() => _step += 1);
          } else {
            _finishSetup();
          }
        },
        onStepCancel: () {
          if (_step > 0) {
            setState(() => _step -= 1);
          } else if (widget.isModal) {
            Navigator.of(context).pop();
          }
        },
        controlsBuilder: (context, details) {
          final isLast = _step == steps.length - 1;
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                FilledButton(
                  onPressed: _saving ? null : details.onStepContinue,
                  child: Text(
                    _saving
                        ? 'Saving...'
                        : (isLast ? 'Finish Setup' : 'Continue'),
                  ),
                ),
                const SizedBox(width: 12),
                if (_step > 0 || widget.isModal)
                  TextButton(
                    onPressed: details.onStepCancel,
                    child: Text(_step == 0 ? 'Cancel' : 'Back'),
                  ),
              ],
            ),
          );
        },
        steps: steps,
      ),
    );
  }

  Widget _buildStep1(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        TextField(
          controller: _nameCtrl,
          decoration: const InputDecoration(
            labelText: 'Semester Name',
            hintText: 'e.g. S4',
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _pickDate(
                  initial: _startDate,
                  onPicked: (d) => _startDate = d,
                ),
                icon: const Icon(Icons.event),
                label: Text('Start: ${_startDate.toIso()}'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _pickDate(
                  initial: _endDate,
                  onPicked: (d) => _endDate = d,
                ),
                icon: const Icon(Icons.event_available),
                label: Text('End: ${_endDate.toIso()}'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          'Minimum Attendance Required: $_defaultMinPercent%',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        Slider(
          value: _defaultMinPercent.toDouble(),
          min: 50,
          max: 100,
          divisions: 50,
          label: '$_defaultMinPercent%',
          onChanged: (v) => setState(() => _defaultMinPercent = v.round()),
        ),
        const SizedBox(height: 8),
        Text('Working Days', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var d = 1; d <= 7; d++)
              FilterChip(
                label: Text(_dayShort[d - 1]),
                selected: _workingDays.contains(d),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _workingDays.add(d);
                    } else if (_workingDays.length > 1) {
                      _workingDays.remove(d);
                    }
                  });
                },
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep2(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Declared holidays are excluded from held classes and notifications.',
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _showAddHolidayDialog,
          icon: const Icon(Icons.add),
          label: const Text('Add Holiday or Break'),
        ),
        const SizedBox(height: 12),
        if (_holidays.isEmpty)
          Text(
            'No holidays added yet. You can also add them later in Settings.',
            style: Theme.of(context).textTheme.bodySmall,
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final h in _holidays)
                InputChip(
                  label: Text('${h.date.toIso()} • ${h.label}'),
                  onDeleted: () => setState(
                    () => _holidays.removeWhere((x) => x.date == h.date),
                  ),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildStep3(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(
              value: true,
              icon: Icon(Icons.code),
              label: Text('Import Markdown'),
            ),
            ButtonSegment(
              value: false,
              icon: Icon(Icons.edit_calendar),
              label: Text('Manual Builder'),
            ),
          ],
          selected: {_useMarkdownMode},
          onSelectionChanged: (s) =>
              setState(() => _useMarkdownMode = s.first),
        ),
        const SizedBox(height: 14),
        if (_useMarkdownMode)
          MarkdownTimetableEditor(
            onApplyParsed: _applyParsedToDraft,
            applyButtonLabel: 'Use This Timetable',
          )
        else ...[
          Row(
            children: [
              Text(
                'Subjects (${_subjects.length})',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const Spacer(),
              FilledButton.tonalIcon(
                onPressed: _showAddManualSubjectDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add Subject'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < _subjects.length; i++)
            ListTile(
              dense: true,
              title: Text('${_subjects[i].code} • ${_subjects[i].name}'),
              subtitle: Text(
                '${_subjects[i].type.label} • ${_subjects[i].sessionUnits}h/session • Min ${_subjects[i].minBps ~/ 100}%',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () {
                  final code = _subjects[i].code;
                  setState(() {
                    _subjects.removeAt(i);
                    _slots.removeWhere((sl) => sl.subjectCode == code);
                  });
                },
              ),
            ),
          const Divider(height: 24),
          Row(
            children: [
              Text(
                'Weekly Schedule (${_slots.length})',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const Spacer(),
              FilledButton.tonalIcon(
                onPressed: _showAddManualSlotDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add Class'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < _slots.length; i++)
            ListTile(
              dense: true,
              title: Text(
                '${_dayShort[_slots[i].dayOfWeek - 1]} • ${_slots[i].subjectCode}',
              ),
              subtitle: Text(
                '${_fmtMin(_slots[i].startMinutes)}-${_fmtMin(_slots[i].endMinutes)}${_slots[i].room.isEmpty ? '' : ' • ${_slots[i].room}'}',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => setState(() => _slots.removeAt(i)),
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildStep4(BuildContext context) {
    if (_subjects.isEmpty) {
      return const Text(
        'No subjects yet — go back to Timetable to import Markdown or add subjects manually, or finish now and add them later.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Set how many hours each session counts (e.g. 2 for labs), and enter past attendance if joining mid-semester.',
        ),
        const SizedBox(height: 12),
        for (final subj in _subjects)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${subj.code} • ${subj.name}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Hours/session:'),
                      const Spacer(),
                      IconButton(
                        onPressed: subj.sessionUnits > 1
                            ? () => setState(() => subj.sessionUnits--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('${subj.sessionUnits}'),
                      IconButton(
                        onPressed: subj.sessionUnits < 6
                            ? () => setState(() => subj.sessionUnits++)
                            : null,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          initialValue: '${subj.priorAttendedSessions}',
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Past Attended',
                            isDense: true,
                          ),
                          onChanged: (v) {
                            subj.priorAttendedSessions =
                                (int.tryParse(v) ?? 0).clamp(0, 500);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          initialValue: '${subj.priorHeldSessions}',
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Past Held',
                            isDense: true,
                          ),
                          onChanged: (v) {
                            subj.priorHeldSessions =
                                (int.tryParse(v) ?? 0).clamp(0, 500);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  static String _fmtMin(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }
}
