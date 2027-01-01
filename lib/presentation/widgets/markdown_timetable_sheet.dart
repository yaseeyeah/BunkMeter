import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/calculations/headroom_calculator.dart';
import '../../domain/parsers/markdown_timetable_parser.dart';

/// Reusable widget for importing, previewing, copying template, and exporting
/// Markdown timetables with line-numbered diagnostics.
class MarkdownTimetableEditor extends StatefulWidget {
  const MarkdownTimetableEditor({
    super.key,
    this.initialMarkdown = '',
    this.onApplyParsed,
    this.applyButtonLabel = 'Import Timetable',
  });

  final String initialMarkdown;
  final void Function(ParsedTimetable parsed)? onApplyParsed;
  final String applyButtonLabel;

  @override
  State<MarkdownTimetableEditor> createState() =>
      _MarkdownTimetableEditorState();
}

class _MarkdownTimetableEditorState extends State<MarkdownTimetableEditor> {
  late final TextEditingController _controller;
  ParsedTimetable? _parsed;
  bool _showLineNumbers = true;

  static const _dayLabels = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialMarkdown);
    if (widget.initialMarkdown.trim().isNotEmpty) {
      _parsed = MarkdownTimetableParser.parse(widget.initialMarkdown);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _reparse(String value) {
    setState(() {
      if (value.trim().isEmpty) {
        _parsed = null;
      } else {
        _parsed = MarkdownTimetableParser.parse(value);
      }
    });
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['md', 'markdown', 'txt'],
        withData: true,
      );
      if (result == null || result.files.isEmpty) return;
      final picked = result.files.first;
      String content;
      if (picked.bytes != null) {
        content = utf8.decode(picked.bytes!);
      } else if (picked.path != null) {
        content = await File(picked.path!).readAsString();
      } else {
        return;
      }
      _controller.text = content;
      _reparse(content);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not read file: $e')),
      );
    }
  }

  Future<void> _copyTemplate() async {
    await Clipboard.setData(
      const ClipboardData(text: MarkdownTimetableParser.sampleTemplate),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sample Markdown template copied to clipboard'),
      ),
    );
  }

  void _loadSample() {
    _controller.text = MarkdownTimetableParser.sampleTemplate;
    _reparse(MarkdownTimetableParser.sampleTemplate);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final parsed = _parsed;
    final lines = _controller.text.split('\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.upload_file),
              label: const Text('Pick .md File'),
            ),
            OutlinedButton.icon(
              onPressed: _copyTemplate,
              icon: const Icon(Icons.copy),
              label: const Text('Copy template'),
            ),
            TextButton.icon(
              onPressed: _loadSample,
              icon: const Icon(Icons.auto_fix_high),
              label: const Text('Load sample'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _controller,
          maxLines: 10,
          minLines: 7,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
          decoration: InputDecoration(
            labelText: 'Markdown Timetable',
            hintText: 'Paste Markdown timetable here or pick a .md file...',
            alignLabelWithHint: true,
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    tooltip: 'Clear',
                    onPressed: () {
                      _controller.clear();
                      _reparse('');
                    },
                    icon: const Icon(Icons.clear),
                  )
                : null,
          ),
          onChanged: _reparse,
        ),
        if (_controller.text.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${lines.length} lines',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () =>
                    setState(() => _showLineNumbers = !_showLineNumbers),
                icon: Icon(
                  _showLineNumbers
                      ? Icons.visibility_off_outlined
                      : Icons.format_list_numbered,
                  size: 18,
                ),
                label: Text(
                  _showLineNumbers ? 'Hide line guide' : 'Show line guide',
                ),
              ),
            ],
          ),
          if (_showLineNumbers && parsed != null && parsed.issues.isNotEmpty)
            Container(
              constraints: const BoxConstraints(maxHeight: 130),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: lines.length,
                itemBuilder: (context, idx) {
                  final lineNo = idx + 1;
                  final hasErr = parsed.issues.any(
                    (i) => i.lineNumber == lineNo && i.isError,
                  );
                  return Container(
                    color: hasErr
                        ? scheme.errorContainer.withValues(alpha: 0.5)
                        : null,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 1,
                    ),
                    child: Text(
                      '${lineNo.toString().padLeft(2)} | ${lines[idx]}',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5,
                        color: hasErr ? scheme.onErrorContainer : null,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
        if (parsed != null) ...[
          const SizedBox(height: 12),
          if (parsed.issues.isNotEmpty)
            Card(
              color: parsed.hasErrors
                  ? scheme.errorContainer
                  : scheme.tertiaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          parsed.hasErrors
                              ? Icons.error_outline
                              : Icons.warning_amber_rounded,
                          color: parsed.hasErrors
                              ? scheme.onErrorContainer
                              : scheme.onTertiaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          parsed.hasErrors
                              ? '${parsed.errors.length} error(s) found'
                              : '${parsed.warnings.length} warning(s)',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                color: parsed.hasErrors
                                    ? scheme.onErrorContainer
                                    : scheme.onTertiaryContainer,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    for (final issue in parsed.issues)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '• Line ${issue.lineNumber}: ${issue.message}',
                          style: TextStyle(
                            fontSize: 13,
                            color: parsed.hasErrors
                                ? scheme.onErrorContainer
                                : scheme.onTertiaryContainer,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          if (!parsed.hasErrors) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: scheme.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Preview: ${parsed.semesterName}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Chip(
                          label: Text(
                            'Min ${HeadroomCalculator.formatPercent(parsed.defaultMinBps)}',
                          ),
                        ),
                      ],
                    ),
                    if (parsed.startDate != null && parsed.endDate != null)
                      Text(
                        '${parsed.startDate!.toIso()} → ${parsed.endDate!.toIso()}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    const SizedBox(height: 10),
                    Text(
                      'Subjects (${parsed.subjects.length})',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final s in parsed.subjects)
                          Chip(
                            label: Text(
                              '${s.code} • ${s.name} (${s.type.label}, ${HeadroomCalculator.formatPercent(s.minBps)})',
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Weekly Classes (${parsed.slots.length})',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 4),
                    for (final slot in parsed.slots)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          '${_dayLabels[slot.dayOfWeek - 1]} ${slot.timeRange} • ${slot.subjectCode}${slot.room.isEmpty ? '' : ' (${slot.room})'}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (widget.onApplyParsed != null) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => widget.onApplyParsed!(parsed),
                icon: const Icon(Icons.check),
                label: Text(widget.applyButtonLabel),
              ),
            ],
          ],
        ],
      ],
    );
  }
}
