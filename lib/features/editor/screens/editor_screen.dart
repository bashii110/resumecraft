import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/pdf_services.dart';
import '../../preview/screen/customization_screen.dart';
import '../../resume/providers/resume_provider.dart';
import '../../resume/models/resume_model.dart';
import '../widgets/certification_form.dart';
import '../widgets/experiance_form.dart';
import '../widgets/personal_info_form.dart';
import '../widgets/education_form.dart';
import '../widgets/skills_form.dart';
import '../widgets/projects_form.dart';
import '../../preview/widgets/resume_preview.dart';


class EditorScreen extends ConsumerStatefulWidget {
  const EditorScreen({super.key});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen> {
  int _selectedIndex = 0;
  bool _showPreview = false;

  final List<({IconData icon, String label, String key})> _sections = [
    (icon: Icons.person, label: 'Personal Info', key: 'personal'),
    (icon: Icons.school, label: 'Education', key: 'education'),
    (icon: Icons.work, label: 'Experience', key: 'experience'),
    (icon: Icons.tips_and_updates, label: 'Skills', key: 'skills'),
    (icon: Icons.code, label: 'Projects', key: 'projects'),
    (icon: Icons.workspace_premium, label: 'Certifications', key: 'certifications'),
  ];

  @override
  Widget build(BuildContext context) {
    final resume = ref.watch(currentResumeProvider);
    final isTablet = MediaQuery.of(context).size.width > 900;

    if (resume == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Loading...')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(resume.title),
        actions: [
          // Completion indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${resume.completionPercentage}%',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Customize button
          IconButton(
            icon: const Icon(Icons.palette),
            tooltip: 'Customize',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CustomizationScreen(),
                ),
              );
            },
          ),

          // Preview toggle (mobile)
          if (!isTablet)
            IconButton(
              icon: Icon(_showPreview ? Icons.edit : Icons.visibility),
              tooltip: _showPreview ? 'Edit' : 'Preview',
              onPressed: () {
                setState(() => _showPreview = !_showPreview);
              },
            ),

          // Export PDF
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Export PDF',
            onPressed: () => _exportPDF(resume),
          ),

          // More options
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              PopupMenuItem(
                onTap: () => _editTitle(resume),
                child: const Row(
                  children: [
                    Icon(Icons.edit),
                    SizedBox(width: 12),
                    Text('Rename'),
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: () => _previewPDF(resume),
                child: const Row(
                  children: [
                    Icon(Icons.preview),
                    SizedBox(width: 12),
                    Text('Preview PDF'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: isTablet
          ? Row(
        children: [
          Expanded(
            flex: 5,
            child: _buildEditorContent(),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 5,
            child: ResumePreview(resume: resume),
          ),
        ],
      )
          : _showPreview
          ? ResumePreview(resume: resume)
          : _buildEditorContent(),
    );
  }

  Widget _buildEditorContent() {
    return Row(
      children: [
        NavigationRail(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          labelType: NavigationRailLabelType.all,
          destinations: _sections
              .map((section) => NavigationRailDestination(
            icon: Icon(section.icon),
            label: Text(section.label),
          ))
              .toList(),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: _buildFormSection(),
        ),
      ],
    );
  }

  Widget _buildFormSection() {
    return IndexedStack(
      index: _selectedIndex,
      children: const [
        PersonalInfoForm(),
        EducationForm(),
        ExperienceForm(),
        SkillsForm(),
        ProjectsForm(),
        CertificationsForm(),
      ],
    );
  }

  Future<void> _editTitle(ResumeModel resume) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (!mounted) return;

    final controller = TextEditingController(text: resume.title);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename Resume'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Resume Title',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                ref.read(currentResumeProvider.notifier).updateTitle(controller.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _exportPDF(ResumeModel resume) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Generating PDF...')),
      );

      final file = await PdfService.generatePDF(resume);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('PDF saved: ${file.path}'),
            action: SnackBarAction(
              label: 'Preview',
              onPressed: () => _previewPDF(resume),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  Future<void> _previewPDF(ResumeModel resume) async {
    try {
      await PdfService.previewPDF(resume);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }
}