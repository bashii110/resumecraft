import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../resume/providers/resume_provider.dart';
import '../../resume/models/resume_model.dart';
import '../../editor/screens/editor_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumes = ref.watch(allResumesProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar.large(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ResumeCraft',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Build your perfect resume',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  tooltip: 'About',
                  onPressed: () => _showAboutDialog(context),
                ),
              ],
            ),
            if (resumes.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.description_outlined,
                        size: 80,
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'No resumes yet',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Create your first professional resume',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 32),
                      FilledButton.icon(
                        onPressed: () => _createNewResume(context, ref),
                        icon: const Icon(Icons.add),
                        label: const Text('Create Resume'),
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 400,
                    childAspectRatio: 1.4,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final resume = resumes[index];
                      return _ResumeCard(
                        resume: resume,
                        onTap: () => _openResume(context, ref, resume),
                        onDelete: () => _deleteResume(context, ref, resume),
                        onDuplicate: () => _duplicateResume(context, ref, resume),
                      );
                    },
                    childCount: resumes.length,
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: resumes.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: () => _createNewResume(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('New Resume'),
      )
          : null,
    );
  }

  void _createNewResume(BuildContext context, WidgetRef ref) {
    ref.read(currentResumeProvider.notifier).createNewResume();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditorScreen()),
    ).then((_) {
      ref.read(allResumesProvider.notifier).loadResumes();
    });
  }

  void _openResume(BuildContext context, WidgetRef ref, ResumeModel resume) {
    ref.read(currentResumeProvider.notifier).setResume(resume);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditorScreen()),
    ).then((_) {
      ref.read(allResumesProvider.notifier).loadResumes();
    });
  }

  void _deleteResume(BuildContext context, WidgetRef ref, ResumeModel resume) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Resume'),
        content: Text('Are you sure you want to delete "${resume.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              ref.read(allResumesProvider.notifier).deleteResume(resume.id);
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _duplicateResume(BuildContext context, WidgetRef ref, ResumeModel resume) async {
    final newResume = await ref.read(allResumesProvider.notifier).duplicateResume(resume);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Duplicated as "${newResume.title}"')),
      );
    }
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'ResumeCraft',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.description, size: 48),
      children: [
        const Text(
          'An offline, AI-style resume builder designed for fresh graduates and professionals.',
        ),
      ],
    );
  }
}

class _ResumeCard extends StatelessWidget {
  final ResumeModel resume;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onDuplicate;

  const _ResumeCard({
    required this.resume,
    required this.onTap,
    required this.onDelete,
    required this.onDuplicate,
  });

  @override
  Widget build(BuildContext context) {
    final completion = resume.completionPercentage;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with completion indicator
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          resume.title,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      PopupMenuButton(
                        icon: const Icon(Icons.more_vert),
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            onTap: onDuplicate,
                            child: const Row(
                              children: [
                                Icon(Icons.copy),
                                SizedBox(width: 12),
                                Text('Duplicate'),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            onTap: onDelete,
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Theme.of(context).colorScheme.error),
                                const SizedBox(width: 12),
                                Text('Delete', style: TextStyle(color: Theme.of(context).colorScheme.error)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: completion / 100,
                            minHeight: 6,
                            backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$completion%',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (resume.personalInfo.fullName.isNotEmpty) ...[
                      Text(
                        resume.personalInfo.fullName,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                    ],
                    Text(
                      DateFormat('MMM dd, yyyy').format(resume.updatedAt),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Spacer(),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _InfoChip(
                          icon: Icons.school,
                          label: '${resume.education.length}',
                          tooltip: 'Education',
                        ),
                        _InfoChip(
                          icon: Icons.work,
                          label: '${resume.experience.length}',
                          tooltip: 'Experience',
                        ),
                        _InfoChip(
                          icon: Icons.code,
                          label: '${resume.projects.length}',
                          tooltip: 'Projects',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String tooltip;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Chip(
        avatar: Icon(icon, size: 16),
        label: Text(label),
        labelStyle: Theme.of(context).textTheme.labelSmall,
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
      ),
    );
  }
}