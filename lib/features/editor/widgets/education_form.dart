import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../resume/models/education.dart';
import '../../resume/providers/resume_provider.dart';
import '../../resume/models/resume_model.dart';

class EducationForm extends ConsumerWidget {
  const EducationForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resume = ref.watch(currentResumeProvider);
    final education = resume?.education ?? [];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Education',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Add your educational background',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => _showEducationDialog(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Add Education'),
              ),
            ],
          ),
        ),
        Expanded(
          child: education.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.school_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'No education added yet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Add your degrees and certifications',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
              : ListView.separated(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            itemCount: education.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final edu = education[index];
              return _EducationCard(
                education: edu,
                onEdit: () => _showEducationDialog(context, ref, edu, index),
                onDelete: () {
                  ref.read(currentResumeProvider.notifier).deleteEducation(index);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showEducationDialog(BuildContext context, WidgetRef ref,
      [Education? education, int? index]) {
    showDialog(
      context: context,
      builder: (context) => _EducationDialog(
        education: education,
        onSave: (edu) {
          if (index != null) {
            ref.read(currentResumeProvider.notifier).updateEducation(index, edu);
          } else {
            ref.read(currentResumeProvider.notifier).addEducation(edu);
          }
        },
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  final Education education;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _EducationCard({
    required this.education,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = education.isCurrently
        ? '${DateFormat('MMM yyyy').format(education.startDate)} - Present'
        : '${DateFormat('MMM yyyy').format(education.startDate)} - ${education.endDate != null ? DateFormat('MMM yyyy').format(education.endDate!) : ''}';

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          education.degree,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('${education.institution} • ${education.location}'),
            Text(dateStr),
            if (education.grade.isNotEmpty) Text('Grade: ${education.grade}'),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: onEdit,
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _EducationDialog extends StatefulWidget {
  final Education? education;
  final Function(Education) onSave;

  const _EducationDialog({this.education, required this.onSave});

  @override
  State<_EducationDialog> createState() => _EducationDialogState();
}

class _EducationDialogState extends State<_EducationDialog> {
  late TextEditingController _degreeController;
  late TextEditingController _institutionController;
  late TextEditingController _locationController;
  late TextEditingController _gradeController;
  late TextEditingController _descriptionController;
  late DateTime _startDate;
  DateTime? _endDate;
  bool _isCurrently = false;

  @override
  void initState() {
    super.initState();
    _degreeController = TextEditingController(text: widget.education?.degree ?? '');
    _institutionController =
        TextEditingController(text: widget.education?.institution ?? '');
    _locationController = TextEditingController(text: widget.education?.location ?? '');
    _gradeController = TextEditingController(text: widget.education?.grade ?? '');
    _descriptionController =
        TextEditingController(text: widget.education?.description ?? '');
    _startDate = widget.education?.startDate ?? DateTime.now();
    _endDate = widget.education?.endDate;
    _isCurrently = widget.education?.isCurrently ?? false;
  }

  @override
  void dispose() {
    _degreeController.dispose();
    _institutionController.dispose();
    _locationController.dispose();
    _gradeController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.education == null ? 'Add Education' : 'Edit Education'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _degreeController,
                decoration: const InputDecoration(
                  labelText: 'Degree *',
                  hintText: 'Bachelor of Science in Computer Science',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _institutionController,
                decoration: const InputDecoration(
                  labelText: 'Institution *',
                  hintText: 'University Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  hintText: 'City, State',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _startDate,
                          firstDate: DateTime(1950),
                          lastDate: DateTime.now(),
                        );
                        if (date != null) {
                          setState(() => _startDate = date);
                        }
                      },
                      child: Text('Start: ${DateFormat('MMM yyyy').format(_startDate)}'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _isCurrently
                        ? const OutlinedButton(
                      onPressed: null,
                      child: Text('Present'),
                    )
                        : OutlinedButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _endDate ?? DateTime.now(),
                          firstDate: _startDate,
                          lastDate: DateTime(2100),
                        );
                        if (date != null) {
                          setState(() => _endDate = date);
                        }
                      },
                      child: Text(_endDate != null
                          ? 'End: ${DateFormat('MMM yyyy').format(_endDate!)}'
                          : 'End Date'),
                    ),
                  ),
                ],
              ),
              CheckboxListTile(
                title: const Text('I currently study here'),
                value: _isCurrently,
                onChanged: (value) {
                  setState(() {
                    _isCurrently = value ?? false;
                    if (_isCurrently) _endDate = null;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _gradeController,
                decoration: const InputDecoration(
                  labelText: 'Grade/GPA',
                  hintText: '3.8/4.0',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Relevant coursework, achievements, etc.',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (_degreeController.text.isEmpty ||
                _institutionController.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please fill required fields')),
              );
              return;
            }

            final education = Education(
              id: widget.education?.id ??
                  DateTime.now().millisecondsSinceEpoch.toString(),
              degree: _degreeController.text,
              institution: _institutionController.text,
              location: _locationController.text,
              startDate: _startDate,
              endDate: _isCurrently ? null : _endDate,
              isCurrently: _isCurrently,
              grade: _gradeController.text,
              description: _descriptionController.text,
            );

            widget.onSave(education);
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}