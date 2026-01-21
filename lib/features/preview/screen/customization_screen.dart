import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import '../../resume/providers/resume_provider.dart';
import '../../resume/models/resume_model.dart';

class CustomizationScreen extends ConsumerWidget {
  const CustomizationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resume = ref.watch(currentResumeProvider);

    if (resume == null) {
      return const Scaffold(
        body: Center(child: Text('No resume selected')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customize Resume'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Template Selection
          Text(
            'Template',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _TemplateSelector(currentTemplate: resume.style.template),

          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 32),

          // Font Family
          Text(
            'Font Family',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _FontFamilySelector(currentFont: resume.style.fontFamily),

          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 32),

          // Font Size
          Text(
            'Font Size',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _FontSizeSlider(currentSize: resume.style.fontSize),

          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 32),

          // Colors
          Text(
            'Colors',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ColorPicker(
                  label: 'Primary Color',
                  color: Color(resume.style.primaryColor),
                  onColorChanged: (color) {
                    ref.read(currentResumeProvider.notifier).updateStyle(
                      resume.style.copyWith(primaryColor: color.value),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _ColorPicker(
                  label: 'Accent Color',
                  color: Color(resume.style.accentColor),
                  onColorChanged: (color) {
                    ref.read(currentResumeProvider.notifier).updateStyle(
                      resume.style.copyWith(accentColor: color.value),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 32),

          // Section Reordering
          Text(
            'Section Order',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Drag to reorder sections',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          _SectionReorder(sections: resume.sectionOrder),
        ],
      ),
    );
  }
}

class _TemplateSelector extends ConsumerWidget {
  final String currentTemplate;

  const _TemplateSelector({required this.currentTemplate});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templates = [
      ('minimal', 'Minimal', 'ATS-friendly, clean design'),
      ('modern', 'Modern', 'Colored header, contemporary'),
      ('creative', 'Creative', 'Sidebar layout, unique'),
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: templates.map((template) {
        final isSelected = currentTemplate == template.$1;
        return ChoiceChip(
          label: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(template.$2),
              const SizedBox(height: 4),
              Text(
                template.$3,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              final resume = ref.read(currentResumeProvider);
              if (resume != null) {
                ref.read(currentResumeProvider.notifier).updateStyle(
                  resume.style.copyWith(template: template.$1),
                );
              }
            }
          },
        );
      }).toList(),
    );
  }
}

class _FontFamilySelector extends ConsumerWidget {
  final String currentFont;

  const _FontFamilySelector({required this.currentFont});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fonts = ['Roboto', 'Open Sans', 'Lato', 'Montserrat', 'Poppins'];

    return DropdownButtonFormField<String>(
      value: currentFont,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Select Font',
      ),
      items: fonts.map((font) {
        return DropdownMenuItem(
          value: font,
          child: Text(font),
        );
      }).toList(),
      onChanged: (font) {
        if (font != null) {
          final resume = ref.read(currentResumeProvider);
          if (resume != null) {
            ref.read(currentResumeProvider.notifier).updateStyle(
              resume.style.copyWith(fontFamily: font),
            );
          }
        }
      },
    );
  }
}

class _FontSizeSlider extends ConsumerWidget {
  final double currentSize;

  const _FontSizeSlider({required this.currentSize});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Size: ${currentSize.toInt()}pt'),
        Slider(
          value: currentSize,
          min: 9,
          max: 14,
          divisions: 5,
          label: '${currentSize.toInt()}pt',
          onChanged: (value) {
            final resume = ref.read(currentResumeProvider);
            if (resume != null) {
              ref.read(currentResumeProvider.notifier).updateStyle(
                resume.style.copyWith(fontSize: value),
              );
            }
          },
        ),
      ],
    );
  }
}

class _ColorPicker extends StatelessWidget {
  final String label;
  final Color color;
  final ValueChanged<Color> onColorChanged;

  const _ColorPicker({
    required this.label,
    required this.color,
    required this.onColorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _showColorPicker(context),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
          ),
        ),
      ],
    );
  }

  void _showColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: color,
            onColorChanged: onColorChanged,
            pickerAreaHeightPercent: 0.8,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}

class _SectionReorder extends ConsumerStatefulWidget {
  final List<String> sections;

  const _SectionReorder({required this.sections});

  @override
  ConsumerState<_SectionReorder> createState() => _SectionReorderState();
}

class _SectionReorderState extends ConsumerState<_SectionReorder> {
  late List<String> _sections;

  @override
  void initState() {
    super.initState();
    _sections = List.from(widget.sections);
  }

  @override
  Widget build(BuildContext context) {
    final sectionNames = {
      'personal': 'Personal Information',
      'education': 'Education',
      'experience': 'Work Experience',
      'skills': 'Skills',
      'projects': 'Projects',
      'certifications': 'Certifications',
    };

    return ReorderableListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      onReorder: (oldIndex, newIndex) {
        setState(() {
          if (newIndex > oldIndex) {
            newIndex -= 1;
          }
          final item = _sections.removeAt(oldIndex);
          _sections.insert(newIndex, item);
        });
        ref.read(currentResumeProvider.notifier).updateSectionOrder(_sections);
      },
      children: _sections.map((section) {
        return Card(
          key: ValueKey(section),
          child: ListTile(
            leading: const Icon(Icons.drag_handle),
            title: Text(sectionNames[section] ?? section),
          ),
        );
      }).toList(),
    );
  }
}