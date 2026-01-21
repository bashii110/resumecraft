// projects_form.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../resume/models/certifictaion.dart';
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
                child: Text('Projects',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
              ),
              FilledButton.icon(
                onPressed: () {
                  final project = Project(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: 'New Project',
                      description: '',
                      technologies: [],
                      link: '');
                  ref.read(currentResumeProvider.notifier).addProject(project);
                },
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
            itemBuilder: (context, index) => Card(
              child: ListTile(
                title: Text(projects[index].title),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => ref
                      .read(currentResumeProvider.notifier)
                      .deleteProject(index),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// certifications_form.dart
class CertificationsForm extends ConsumerWidget {
  const CertificationsForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final certs = ref.watch(currentResumeProvider)?.certifications ?? [];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Expanded(
                child: Text('Certifications',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
              ),
              FilledButton.icon(
                onPressed: () {
                  final cert = Certification(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: 'New Certification',
                      issuer: '',
                      issueDate: DateTime.now(),
                      credentialId: '');
                  ref.read(currentResumeProvider.notifier).addCertification(cert);
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Certification'),
              ),
            ],
          ),
        ),
        Expanded(
          child: certs.isEmpty
              ? const Center(child: Text('No certifications added'))
              : ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: certs.length,
            itemBuilder: (context, index) => Card(
              child: ListTile(
                title: Text(certs[index].name),
                subtitle: Text(certs[index].issuer),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => ref
                      .read(currentResumeProvider.notifier)
                      .deleteCertification(index),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}