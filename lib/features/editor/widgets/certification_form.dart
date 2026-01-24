import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../resume/models/certifictaion.dart';
import '../../resume/providers/resume_provider.dart';

class CertificationsForm extends ConsumerWidget {
  const CertificationsForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final certs = ref.watch(currentResumeProvider)?.certifications ?? [];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Certifications',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              FilledButton.icon(
                onPressed: () {
                  _showAddCertificationDialog(context, ref);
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
            padding: const EdgeInsets.all(10),
            itemCount: certs.length,
            itemBuilder: (context, index) {
              final cert = certs[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Certification: ${cert.name}'),
                      Text('Issuer: ${cert.issuer}'),
                      Text('Credential ID: ${cert.credentialId}'),
                      Text('Issue Date: ${cert.issueDate.toLocal().toString().split(' ')[0]}'),
                      Text('Expiry Date: ${cert.expiryDate != null ? cert.expiryDate!.toLocal().toString().split(' ')[0] : 'N/A'}'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _showAddCertificationDialog(context , ref),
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

  void _showAddCertificationDialog(BuildContext context, WidgetRef ref) {
    final nameController = TextEditingController();
    final issuerController = TextEditingController();
    final credentialController = TextEditingController();
    DateTime? issueDate = DateTime.now();
    DateTime? expiryDate;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Certification'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Certification Name'),
                ),
                const SizedBox(height: 5,),
                TextField(
                  controller: issuerController,
                  decoration: const InputDecoration(labelText: 'Issuer'),
                ),
                const SizedBox(height: 5,),
                TextField(
                  controller: credentialController,
                  decoration: const InputDecoration(labelText: 'Credential ID'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text('Issue Date: ${issueDate?.toLocal().toString().split(' ')[0]}'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: issueDate ?? DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          issueDate = picked;
                        }
                      },
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text('Expiry Date: ${expiryDate != null ? expiryDate!.toLocal().toString().split(' ')[0] : 'N/A'}'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: expiryDate ?? DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          expiryDate = picked;
                        }
                      },
                    ),
                  ],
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
                final cert = Certification(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  issuer: issuerController.text,
                  credentialId: credentialController.text,
                  issueDate: issueDate ?? DateTime.now(),
                  expiryDate: expiryDate,
                );
                ref.read(currentResumeProvider.notifier).addCertification(cert);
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
