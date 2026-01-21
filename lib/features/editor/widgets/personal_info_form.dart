import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../resume/models/personal_info.dart';
import '../../resume/providers/resume_provider.dart';
import '../../resume/models/resume_model.dart';

class PersonalInfoForm extends ConsumerStatefulWidget {
  const PersonalInfoForm({super.key});

  @override
  ConsumerState<PersonalInfoForm> createState() => _PersonalInfoFormState();
}

class _PersonalInfoFormState extends ConsumerState<PersonalInfoForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _locationController;
  late TextEditingController _linkedinController;
  late TextEditingController _githubController;
  late TextEditingController _websiteController;
  late TextEditingController _summaryController;

  @override
  void initState() {
    super.initState();
    final resume = ref.read(currentResumeProvider);
    final info = resume?.personalInfo ?? PersonalInfo.empty();

    _fullNameController = TextEditingController(text: info.fullName);
    _emailController = TextEditingController(text: info.email);
    _phoneController = TextEditingController(text: info.phone);
    _locationController = TextEditingController(text: info.location);
    _linkedinController = TextEditingController(text: info.linkedin);
    _githubController = TextEditingController(text: info.github);
    _websiteController = TextEditingController(text: info.website);
    _summaryController = TextEditingController(text: info.summary);

    // Add listeners for auto-save
    _fullNameController.addListener(_saveData);
    _emailController.addListener(_saveData);
    _phoneController.addListener(_saveData);
    _locationController.addListener(_saveData);
    _linkedinController.addListener(_saveData);
    _githubController.addListener(_saveData);
    _websiteController.addListener(_saveData);
    _summaryController.addListener(_saveData);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _linkedinController.dispose();
    _githubController.dispose();
    _websiteController.dispose();
    _summaryController.dispose();
    super.dispose();
  }

  void _saveData() {
    if (_formKey.currentState?.validate() ?? false) {
      final info = PersonalInfo(
        fullName: _fullNameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        location: _locationController.text,
        linkedin: _linkedinController.text,
        github: _githubController.text,
        website: _websiteController.text,
        summary: _summaryController.text,
      );
      ref.read(currentResumeProvider.notifier).updatePersonalInfo(info);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tell us about yourself',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 32),

            // Full Name
            TextFormField(
              controller: _fullNameController,
              decoration: const InputDecoration(
                labelText: 'Full Name *',
                hintText: 'John Doe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your full name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Email & Phone
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email *',
                      hintText: 'john@example.com',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone *',
                      hintText: '+1 234 567 8900',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Location
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location',
                hintText: 'New York, NY',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: 24),

            // Links section
            Text(
              'Links',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _linkedinController,
              decoration: const InputDecoration(
                labelText: 'LinkedIn',
                hintText: 'linkedin.com/in/johndoe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.link),
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: _githubController,
              decoration: const InputDecoration(
                labelText: 'GitHub',
                hintText: 'github.com/johndoe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.code),
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: _websiteController,
              decoration: const InputDecoration(
                labelText: 'Website/Portfolio',
                hintText: 'johndoe.com',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.language),
              ),
            ),
            const SizedBox(height: 24),

            // Professional Summary
            Text(
              'Professional Summary',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _summaryController,
              decoration: InputDecoration(
                labelText: 'Summary',
                hintText: 'Write a brief professional summary...',
                border: const OutlineInputBorder(),
                alignLabelWithHint: true,
                helperText: '${_summaryController.text.length}/500 characters',
              ),
              maxLines: 6,
              maxLength: 500,
              validator: (value) {
                if (value != null && value.length > 500) {
                  return 'Summary must be 500 characters or less';
                }
                return null;
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}