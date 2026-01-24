import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../resume/models/resume_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ResumePreview extends StatelessWidget {
  final ResumeModel resume;

  const ResumePreview({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 595, // A4 width in logical pixels
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: _buildTemplate(),
          ),
        ),
      ),
    );
  }

  Widget _buildTemplate() {
    switch (resume.style.template) {
      case 'modern':
        return _ModernTemplate(resume: resume);
      case 'creative':
        return _CreativeTemplate(resume: resume);
      default:
        return _MinimalTemplate(resume: resume);
    }
  }
}

class _MinimalTemplate extends StatelessWidget {
  final ResumeModel resume;

  const _MinimalTemplate({required this.resume});

  void _launchUrl(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }


  @override
  Widget build(BuildContext context) {
    final primaryColor = Color(resume.style.primaryColor);
    final accentColor = Color(resume.style.accentColor);
    final textStyle = GoogleFonts.getFont(resume.style.fontFamily);

    return Padding(
      padding: const EdgeInsets.all(48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            resume.personalInfo.fullName,
            style: textStyle.copyWith(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              if (resume.personalInfo.email.isNotEmpty)
                _ContactInfo(Icons.email, resume.personalInfo.email),
              if (resume.personalInfo.phone.isNotEmpty)
                _ContactInfo(Icons.phone, resume.personalInfo.phone),
              if (resume.personalInfo.location.isNotEmpty)
                _ContactInfo(Icons.location_on, resume.personalInfo.location),
              if (resume.personalInfo.linkedin.isNotEmpty)
                InkWell(
                  onTap: () => _launchUrl(resume.personalInfo.linkedin),
                  child: _ContactInfo(Icons.link, 'LinkedIn'),
                ),
              if (resume.personalInfo.github.isNotEmpty)
                InkWell(
                  onTap: () => _launchUrl(resume.personalInfo.github),
                  child: _ContactInfo(Icons.code, 'GitHub'),
                ),
              if (resume.personalInfo.website.isNotEmpty)
                InkWell(
                  onTap: () => _launchUrl(resume.personalInfo.website),
                  child: const _ContactInfo(Icons.language, 'Portfolio'),
                ),
            ],
          ),
          if (resume.personalInfo.summary.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              resume.personalInfo.summary,
              style: textStyle.copyWith(fontSize: 13, height: 1.5),
            ),
          ],
          const SizedBox(height: 32),

          // Dynamic sections based on order
          ...resume.sectionOrder.map((section) {
            switch (section) {
              case 'education':
                return resume.education.isNotEmpty
                    ? _buildEducationSection(textStyle, accentColor)
                    : const SizedBox.shrink();
              case 'experience':
                return resume.experience.isNotEmpty
                    ? _buildExperienceSection(textStyle, accentColor)
                    : const SizedBox.shrink();
              case 'skills':
                return resume.skills.isNotEmpty
                    ? _buildSkillsSection(textStyle, accentColor)
                    : const SizedBox.shrink();
              case 'projects':
                return resume.projects.isNotEmpty
                    ? _buildProjectsSection(textStyle, accentColor)
                    : const SizedBox.shrink();
              case 'certifications':
                return resume.certifications.isNotEmpty
                    ? _buildCertificationsSection(textStyle, accentColor)
                    : const SizedBox.shrink();
              default:
                return const SizedBox.shrink();
            }
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildEducationSection(TextStyle baseStyle, Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader('EDUCATION', baseStyle, accentColor),
        const SizedBox(height: 16),
        ...resume.education.map((edu) {
          final dateStr = edu.isCurrently
              ? '${DateFormat('MMM yyyy').format(edu.startDate)} - Present'
              : '${DateFormat('MMM yyyy').format(edu.startDate)} - ${edu.endDate != null ? DateFormat('MMM yyyy').format(edu.endDate!) : ''}';

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(edu.degree,
                    style: baseStyle.copyWith(
                        fontSize: 14, fontWeight: FontWeight.bold)),
                Text('${edu.institution} • ${edu.location}',
                    style: baseStyle.copyWith(fontSize: 13)),
                Text(dateStr, style: baseStyle.copyWith(fontSize: 12)),
                if (edu.grade.isNotEmpty)
                  Text('Grade: ${edu.grade}',
                      style: baseStyle.copyWith(fontSize: 12)),
              ],
            ),
          );
        }).toList(),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildExperienceSection(TextStyle baseStyle, Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader('EXPERIENCE', baseStyle, accentColor),
        const SizedBox(height: 16),
        ...resume.experience.map((exp) {
          final dateStr = exp.isCurrently
              ? '${DateFormat('MMM yyyy').format(exp.startDate)} - Present'
              : '${DateFormat('MMM yyyy').format(exp.startDate)} - ${exp.endDate != null ? DateFormat('MMM yyyy').format(exp.endDate!) : ''}';

          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exp.jobTitle,
                    style: baseStyle.copyWith(
                        fontSize: 14, fontWeight: FontWeight.bold)),
                Text('${exp.company} • ${exp.location}',
                    style: baseStyle.copyWith(fontSize: 13)),
                Text(dateStr, style: baseStyle.copyWith(fontSize: 12)),
                if (exp.responsibilities.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  ...exp.responsibilities.map((resp) => Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('• ',
                            style: baseStyle.copyWith(fontSize: 12)),
                        Expanded(
                          child: Text(resp,
                              style: baseStyle.copyWith(fontSize: 12)),
                        ),
                      ],
                    ),
                  )),
                ],
              ],
            ),
          );
        }).toList(),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSkillsSection(TextStyle baseStyle, Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader('SKILLS', baseStyle, accentColor),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: resume.skills.map((skill) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: accentColor),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(skill, style: baseStyle.copyWith(fontSize: 12)),
          )).toList(),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildProjectsSection(TextStyle baseStyle, Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader('PROJECTS', baseStyle, accentColor),
        const SizedBox(height: 16),
        ...resume.projects.map((project) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(project.title,
                  style: baseStyle.copyWith(
                      fontSize: 14, fontWeight: FontWeight.bold)),
              if (project.description.isNotEmpty)
                Text(project.description,
                    style: baseStyle.copyWith(fontSize: 12)),
              if (project.technologies.isNotEmpty)
                Text('Tech: ${project.technologies.join(', ')}',
                    style: baseStyle.copyWith(fontSize: 11)),
            ],
          ),
        )),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildCertificationsSection(TextStyle baseStyle, Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader('CERTIFICATIONS', baseStyle, accentColor),
        const SizedBox(height: 16),
        ...resume.certifications.map((cert) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(cert.name,
                  style: baseStyle.copyWith(
                      fontSize: 13, fontWeight: FontWeight.bold)),
              Text(
                  '${cert.issuer} • Issued ${DateFormat('MMM yyyy').format(cert.issueDate)}',
                  style: baseStyle.copyWith(fontSize: 12)),
            ],
          ),
        )),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final TextStyle baseStyle;
  final Color accentColor;

  const _SectionHeader(this.title, this.baseStyle, this.accentColor);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: baseStyle.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: accentColor,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 2,
          width: 50,
          color: accentColor,
        ),
      ],
    );
  }
}

class _ContactInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactInfo(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.grey[700]),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// Modern Template with colored header
class _ModernTemplate extends StatelessWidget {
  final ResumeModel resume;
  const _ModernTemplate({required this.resume});

  @override
  Widget build(BuildContext context) {
    final accentColor = Color(resume.style.accentColor);
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(40),
          color: accentColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                resume.personalInfo.fullName,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              if (resume.personalInfo.email.isNotEmpty)
                Text(resume.personalInfo.email,
                    style: const TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ),
        _MinimalTemplate(resume: resume),
      ],
    );
  }
}

// Creative Template with sidebar
class _CreativeTemplate extends StatelessWidget {
  final ResumeModel resume;
  const _CreativeTemplate({required this.resume});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 200,
          color: Colors.grey[200],
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(resume.personalInfo.fullName,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              if (resume.skills.isNotEmpty) ...[
                const Text('SKILLS',
                    style:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ...resume.skills.map((s) => Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('• $s', style: const TextStyle(fontSize: 11)),
                )),
              ],
            ],
          ),
        ),
        Expanded(child: _MinimalTemplate(resume: resume)),
      ],
    );
  }
}