import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../resume/models/project.dart';
import '../../resume/providers/resume_provider.dart';

class ProjectsForm extends ConsumerWidget {
  const ProjectsForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(currentResumeProvider)?.projects ?? [];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Projects',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              FilledButton.icon(
                onPressed: () => _showProjectDialog(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Add Project'),
              ),
            ],
          ),
        ),
        Expanded(
          child: projects.isEmpty
              ? const Center(child: Text('No projects added'))
              : ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: projects.length,
            itemBuilder: (context, index) {
              final project = projects[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Title: ${project.title}'),
                      Text('Description: ${project.description}'),
                      Text('Technologies: ${project.technologies.join(', ')}'),
                      Text('Link: ${project.link}'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _showProjectDialog(context, ref, project: project, index: index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => ref.read(currentResumeProvider.notifier).deleteProject(index),
                          ),
                        ],
                      ),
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

  void _showProjectDialog(BuildContext context, WidgetRef ref, {Project? project, int? index}) {
    final titleController = TextEditingController(text: project?.title ?? '');
    final descriptionController = TextEditingController(text: project?.description ?? '');
    final techController = TextEditingController(text: project != null ? project.technologies.join(', ') : '');
    final linkController = TextEditingController(text: project?.link ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(project == null ? 'Add Project' : 'Edit Project'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Project Title'),
                ),
                const SizedBox(height: 12,),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                ),
                const SizedBox(height: 12,),
                TextField(
                  controller: techController,
                  decoration: const InputDecoration(labelText: 'Technologies (comma separated)'),
                ),
                const SizedBox(height: 12,),
                TextField(
                  controller: linkController,
                  decoration: const InputDecoration(labelText: 'Project Link'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final newProject = Project(
                  id: project?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleController.text,
                  description: descriptionController.text,
                  technologies: techController.text.split(',').map((e) => e.trim()).toList(),
                  link: linkController.text,
                );

                if (project != null && index != null) {
                  ref.read(currentResumeProvider.notifier).updateProject(index, newProject);
                } else {
                  ref.read(currentResumeProvider.notifier).addProject(newProject);
                }

                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
