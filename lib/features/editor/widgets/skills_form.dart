import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../resume/providers/resume_provider.dart';

class SkillsForm extends ConsumerStatefulWidget {
  const SkillsForm({super.key});

  @override
  ConsumerState<SkillsForm> createState() => _SkillsFormState();
}

class _SkillsFormState extends ConsumerState<SkillsForm> {
  final _skillController = TextEditingController();

  @override
  void dispose() {
    _skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resume = ref.watch(currentResumeProvider);
    final skills = resume?.skills ?? [];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Skills',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Add your technical and professional skills',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _skillController,
                      decoration: const InputDecoration(
                        labelText: 'Add Skill',
                        hintText: 'e.g., Flutter, JavaScript, Leadership',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (value) => _addSkill(skills),
                    ),
                  ),
                  const SizedBox(width: 16),
                  FilledButton.icon(
                    onPressed: () => _addSkill(skills),
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: skills.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.tips_and_updates_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'No skills added yet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          )
              : GridView.builder(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              childAspectRatio: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: skills.length,
            itemBuilder: (context, index) {
              return Chip(
                label: Text(skills[index]),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () {
                  final updatedSkills = List<String>.from(skills)
                    ..removeAt(index);
                  ref
                      .read(currentResumeProvider.notifier)
                      .updateSkills(updatedSkills);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _addSkill(List<String> currentSkills) {
    final skill = _skillController.text.trim();
    if (skill.isNotEmpty && !currentSkills.contains(skill)) {
      ref
          .read(currentResumeProvider.notifier)
          .updateSkills([...currentSkills, skill]);
      _skillController.clear();
    }
  }
}