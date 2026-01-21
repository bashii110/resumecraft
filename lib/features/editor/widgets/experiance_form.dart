import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../resume/models/experience.dart';
import '../../resume/providers/resume_provider.dart';
import '../../resume/models/resume_model.dart';

// Experience Form Widget - Similar to Education Form
class ExperienceForm extends ConsumerWidget {
  const ExperienceForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resume = ref.watch(currentResumeProvider);
    final experience = resume?.experience ?? [];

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
                    Text('Work Experience',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text('Add your professional experience',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => _showExperienceDialog(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Add Experience'),
              ),
            ],
          ),
        ),
        Expanded(
          child: experience.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.work_outline, size: 64,
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withOpacity(0.3)),
                const SizedBox(height: 16),
                Text('No experience added yet',
                    style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          )
              : ListView.separated(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            itemCount: experience.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final exp = experience[index];
              final dateStr = exp.isCurrently
                  ? '${DateFormat('MMM yyyy').format(exp.startDate)} - Present'
                  : '${DateFormat('MMM yyyy').format(exp.startDate)} - ${exp.endDate != null ? DateFormat('MMM yyyy').format(exp.endDate!) : ''}';
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(exp.jobTitle,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text('${exp.company} • ${exp.location}'),
                      Text(dateStr),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showExperienceDialog(
                              context, ref, exp, index)),
                      IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => ref
                              .read(currentResumeProvider.notifier)
                              .deleteExperience(index)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showExperienceDialog(BuildContext context, WidgetRef ref,
      [Experience? experience, int? index]) {
    // Simplified dialog - in production, create full dialog like Education
    final jobController = TextEditingController(text: experience?.jobTitle ?? '');
    final companyController = TextEditingController(text: experience?.company ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Experience'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: jobController,
              decoration: const InputDecoration(labelText: 'Job Title *'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: companyController,
              decoration: const InputDecoration(labelText: 'Company *'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (jobController.text.isNotEmpty && companyController.text.isNotEmpty) {
                final exp = Experience(
                  id: experience?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                  jobTitle: jobController.text,
                  company: companyController.text,
                  location: '',
                  startDate: DateTime.now(),
                  isCurrently: false,
                  responsibilities: [],
                );
                if (index != null) {
                  ref.read(currentResumeProvider.notifier).updateExperience(index, exp);
                } else {
                  ref.read(currentResumeProvider.notifier).addExperience(exp);
                }
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}