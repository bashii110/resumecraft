import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import '../../features/resume/models/certifictaion.dart';
import '../../features/resume/models/education.dart';
import '../../features/resume/models/experience.dart';
import '../../features/resume/models/project.dart';
import '../../features/resume/models/resume_model.dart';

class PdfService {
  static Future<File> generatePDF(ResumeModel resume) async {
    final pdf = pw.Document();

    // Load font
    final font = await PdfGoogleFonts.robotoRegular();
    final boldFont = await PdfGoogleFonts.robotoBold();

    final primaryColor = PdfColor.fromInt(resume.style.primaryColor);
    final accentColor = PdfColor.fromInt(resume.style.accentColor);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (context) {
          switch (resume.style.template) {
            case 'modern':
              return _buildModernTemplate(
                  resume, font, boldFont, primaryColor, accentColor);
            case 'creative':
              return _buildCreativeTemplate(
                  resume, font, boldFont, primaryColor, accentColor);
            default:
              return _buildMinimalTemplate(
                  resume, font, boldFont, primaryColor, accentColor);
          }
        },
      ),
    );

    // Save to file
    final output = await getTemporaryDirectory();
    final file = File('${output.path}/${resume.title}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  static pw.Widget _buildMinimalTemplate(
      ResumeModel resume,
      pw.Font font,
      pw.Font boldFont,
      PdfColor primaryColor,
      PdfColor accentColor,
      ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Header
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              resume.personalInfo.fullName,
              style: pw.TextStyle(
                font: boldFont,
                fontSize: 24,
                color: primaryColor,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Wrap(
              spacing: 12,
              children: [
                if (resume.personalInfo.email.isNotEmpty)
                  pw.Text(resume.personalInfo.email,
                      style: pw.TextStyle(font: font, fontSize: 10)),
                if (resume.personalInfo.phone.isNotEmpty)
                  pw.Text(resume.personalInfo.phone,
                      style: pw.TextStyle(font: font, fontSize: 10)),
                if (resume.personalInfo.location.isNotEmpty)
                  pw.Text(resume.personalInfo.location,
                      style: pw.TextStyle(font: font, fontSize: 10)),
              ],
            ),
            if (resume.personalInfo.summary.isNotEmpty) ...[
              pw.SizedBox(height: 12),
              pw.Text(
                resume.personalInfo.summary,
                style: pw.TextStyle(font: font, fontSize: 10),
                textAlign: pw.TextAlign.justify,
              ),
            ],
          ],
        ),
        pw.SizedBox(height: 20),

        // Sections based on order
        ...resume.sectionOrder.map((section) {
          switch (section) {
            case 'education':
              return resume.education.isNotEmpty
                  ? _buildEducationSection(
                  resume.education, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'experience':
              return resume.experience.isNotEmpty
                  ? _buildExperienceSection(
                  resume.experience, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'skills':
              return resume.skills.isNotEmpty
                  ? _buildSkillsSection(
                  resume.skills, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'projects':
              return resume.projects.isNotEmpty
                  ? _buildProjectsSection(
                  resume.projects, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'certifications':
              return resume.certifications.isNotEmpty
                  ? _buildCertificationsSection(
                  resume.certifications, font, boldFont, accentColor)
                  : pw.SizedBox();
            default:
              return pw.SizedBox();
          }
        }).toList(),
      ],
    );
  }

  static pw.Widget _buildModernTemplate(
      ResumeModel resume,
      pw.Font font,
      pw.Font boldFont,
      PdfColor primaryColor,
      PdfColor accentColor,
      ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Header with colored background
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(20),
          decoration: pw.BoxDecoration(
            color: accentColor,
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                resume.personalInfo.fullName,
                style: pw.TextStyle(
                  font: boldFont,
                  fontSize: 26,
                  color: PdfColors.white,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Wrap(
                spacing: 16,
                children: [
                  if (resume.personalInfo.email.isNotEmpty)
                    pw.Text(resume.personalInfo.email,
                        style: pw.TextStyle(
                            font: font, fontSize: 10, color: PdfColors.white)),
                  if (resume.personalInfo.phone.isNotEmpty)
                    pw.Text(resume.personalInfo.phone,
                        style: pw.TextStyle(
                            font: font, fontSize: 10, color: PdfColors.white)),
                ],
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 20),

        if (resume.personalInfo.summary.isNotEmpty) ...[
          pw.Text(
            resume.personalInfo.summary,
            style: pw.TextStyle(font: font, fontSize: 10),
            textAlign: pw.TextAlign.justify,
          ),
          pw.SizedBox(height: 20),
        ],

        // Sections
        ...resume.sectionOrder.map((section) {
          switch (section) {
            case 'education':
              return resume.education.isNotEmpty
                  ? _buildEducationSection(
                  resume.education, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'experience':
              return resume.experience.isNotEmpty
                  ? _buildExperienceSection(
                  resume.experience, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'skills':
              return resume.skills.isNotEmpty
                  ? _buildSkillsSection(
                  resume.skills, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'projects':
              return resume.projects.isNotEmpty
                  ? _buildProjectsSection(
                  resume.projects, font, boldFont, accentColor)
                  : pw.SizedBox();
            case 'certifications':
              return resume.certifications.isNotEmpty
                  ? _buildCertificationsSection(
                  resume.certifications, font, boldFont, accentColor)
                  : pw.SizedBox();
            default:
              return pw.SizedBox();
          }
        }).toList(),
      ],
    );
  }

  static pw.Widget _buildCreativeTemplate(
      ResumeModel resume,
      pw.Font font,
      pw.Font boldFont,
      PdfColor primaryColor,
      PdfColor accentColor,
      ) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Left sidebar
        pw.Container(
          width: 180,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                resume.personalInfo.fullName,
                style: pw.TextStyle(
                  font: boldFont,
                  fontSize: 18,
                  color: accentColor,
                ),
              ),
              pw.SizedBox(height: 12),
              if (resume.personalInfo.email.isNotEmpty)
                _buildContactItem('Email', resume.personalInfo.email, font),
              if (resume.personalInfo.phone.isNotEmpty)
                _buildContactItem('Phone', resume.personalInfo.phone, font),
              if (resume.personalInfo.location.isNotEmpty)
                _buildContactItem(
                    'Location', resume.personalInfo.location, font),
              pw.SizedBox(height: 20),
              if (resume.skills.isNotEmpty)
                _buildSidebarSkills(resume.skills, font, boldFont, accentColor),
            ],
          ),
        ),
        pw.SizedBox(width: 20),

        // Right content
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              if (resume.personalInfo.summary.isNotEmpty) ...[
                pw.Text(
                  'PROFESSIONAL SUMMARY',
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 12,
                    color: accentColor,
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Text(
                  resume.personalInfo.summary,
                  style: pw.TextStyle(font: font, fontSize: 9),
                  textAlign: pw.TextAlign.justify,
                ),
                pw.SizedBox(height: 16),
              ],

              ...resume.sectionOrder.where((s) => s != 'skills').map((section) {
                switch (section) {
                  case 'education':
                    return resume.education.isNotEmpty
                        ? _buildEducationSection(
                        resume.education, font, boldFont, accentColor)
                        : pw.SizedBox();
                  case 'experience':
                    return resume.experience.isNotEmpty
                        ? _buildExperienceSection(
                        resume.experience, font, boldFont, accentColor)
                        : pw.SizedBox();
                  case 'projects':
                    return resume.projects.isNotEmpty
                        ? _buildProjectsSection(
                        resume.projects, font, boldFont, accentColor)
                        : pw.SizedBox();
                  case 'certifications':
                    return resume.certifications.isNotEmpty
                        ? _buildCertificationsSection(
                        resume.certifications, font, boldFont, accentColor)
                        : pw.SizedBox();
                  default:
                    return pw.SizedBox();
                }
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildContactItem(String label, String value, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(label,
              style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.grey600)),
          pw.Text(value, style: pw.TextStyle(font: font, fontSize: 9)),
        ],
      ),
    );
  }

  static pw.Widget _buildSidebarSkills(
      List<String> skills, pw.Font font, pw.Font boldFont, PdfColor accentColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('SKILLS',
            style: pw.TextStyle(font: boldFont, fontSize: 12, color: accentColor)),
        pw.SizedBox(height: 8),
        ...skills.map((skill) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 4),
          child: pw.Text('• $skill', style: pw.TextStyle(font: font, fontSize: 9)),
        )),
      ],
    );
  }

  static pw.Widget _buildEducationSection(
      List<Education> education, pw.Font font, pw.Font boldFont, PdfColor accentColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('EDUCATION',
            style: pw.TextStyle(font: boldFont, fontSize: 14, color: accentColor)),
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 4, bottom: 12),
          height: 2,
          width: 40,
          color: accentColor,
        ),
        ...education.map((edu) {
          final dateStr = edu.isCurrently
              ? '${DateFormat('MMM yyyy').format(edu.startDate)} - Present'
              : '${DateFormat('MMM yyyy').format(edu.startDate)} - ${edu.endDate != null ? DateFormat('MMM yyyy').format(edu.endDate!) : ''}';

          return pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(edu.degree,
                    style: pw.TextStyle(font: boldFont, fontSize: 11)),
                pw.Text('${edu.institution} • ${edu.location}',
                    style: pw.TextStyle(font: font, fontSize: 10)),
                pw.Text(dateStr,
                    style:
                    pw.TextStyle(font: font, fontSize: 9, color: PdfColors.grey700)),
                if (edu.grade.isNotEmpty)
                  pw.Text('Grade: ${edu.grade}',
                      style: pw.TextStyle(font: font, fontSize: 9)),
                if (edu.description.isNotEmpty)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 4),
                    child: pw.Text(edu.description,
                        style: pw.TextStyle(font: font, fontSize: 9)),
                  ),
              ],
            ),
          );
        }).toList(),
        pw.SizedBox(height: 8),
      ],
    );
  }

  static pw.Widget _buildExperienceSection(
      List<Experience> experience, pw.Font font, pw.Font boldFont, PdfColor accentColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('EXPERIENCE',
            style: pw.TextStyle(font: boldFont, fontSize: 14, color: accentColor)),
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 4, bottom: 12),
          height: 2,
          width: 40,
          color: accentColor,
        ),
        ...experience.map((exp) {
          final dateStr = exp.isCurrently
              ? '${DateFormat('MMM yyyy').format(exp.startDate)} - Present'
              : '${DateFormat('MMM yyyy').format(exp.startDate)} - ${exp.endDate != null ? DateFormat('MMM yyyy').format(exp.endDate!) : ''}';

          return pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 14),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(exp.jobTitle,
                    style: pw.TextStyle(font: boldFont, fontSize: 11)),
                pw.Text('${exp.company} • ${exp.location}',
                    style: pw.TextStyle(font: font, fontSize: 10)),
                pw.Text(dateStr,
                    style:
                    pw.TextStyle(font: font, fontSize: 9, color: PdfColors.grey700)),
                if (exp.responsibilities.isNotEmpty) ...[
                  pw.SizedBox(height: 6),
                  ...exp.responsibilities.map((resp) => pw.Padding(
                    padding: const pw.EdgeInsets.only(left: 12, bottom: 3),
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('• ', style: pw.TextStyle(font: font, fontSize: 9)),
                        pw.Expanded(
                          child: pw.Text(resp,
                              style: pw.TextStyle(font: font, fontSize: 9)),
                        ),
                      ],
                    ),
                  )),
                ],
              ],
            ),
          );
        }).toList(),
        pw.SizedBox(height: 8),
      ],
    );
  }

  static pw.Widget _buildSkillsSection(
      List<String> skills, pw.Font font, pw.Font boldFont, PdfColor accentColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('SKILLS',
            style: pw.TextStyle(font: boldFont, fontSize: 14, color: accentColor)),
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 4, bottom: 12),
          height: 2,
          width: 40,
          color: accentColor,
        ),
        pw.Wrap(
          spacing: 8,
          runSpacing: 8,
          children: skills
              .map((skill) => pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: accentColor),
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Text(skill, style: pw.TextStyle(font: font, fontSize: 9)),
          ))
              .toList(),
        ),
        pw.SizedBox(height: 16),
      ],
    );
  }

  static pw.Widget _buildProjectsSection(
      List<Project> projects, pw.Font font, pw.Font boldFont, PdfColor accentColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('PROJECTS',
            style: pw.TextStyle(font: boldFont, fontSize: 14, color: accentColor)),
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 4, bottom: 12),
          height: 2,
          width: 40,
          color: accentColor,
        ),
        ...projects.map((project) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 12),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(project.title,
                  style: pw.TextStyle(font: boldFont, fontSize: 11)),
              if (project.description.isNotEmpty)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 4),
                  child: pw.Text(project.description,
                      style: pw.TextStyle(font: font, fontSize: 9)),
                ),
              if (project.technologies.isNotEmpty)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 4),
                  child: pw.Text(
                    'Tech: ${project.technologies.join(', ')}',
                    style: pw.TextStyle(
                        font: font, fontSize: 9, color: PdfColors.grey700),
                  ),
                ),
            ],
          ),
        )),
        pw.SizedBox(height: 8),
      ],
    );
  }

  static pw.Widget _buildCertificationsSection(
      List<Certification> certifications,
      pw.Font font,
      pw.Font boldFont,
      PdfColor accentColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('CERTIFICATIONS',
            style: pw.TextStyle(font: boldFont, fontSize: 14, color: accentColor)),
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 4, bottom: 12),
          height: 2,
          width: 40,
          color: accentColor,
        ),
        ...certifications.map((cert) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 8),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(cert.name, style: pw.TextStyle(font: boldFont, fontSize: 10)),
              pw.Text(
                '${cert.issuer} • Issued ${DateFormat('MMM yyyy').format(cert.issueDate)}',
                style: pw.TextStyle(font: font, fontSize: 9),
              ),
            ],
          ),
        )),
      ],
    );
  }

  static Future<void> previewPDF(ResumeModel resume) async {
    final pdf = pw.Document();

    final font = await PdfGoogleFonts.robotoRegular();
    final boldFont = await PdfGoogleFonts.robotoBold();

    final primaryColor = PdfColor.fromInt(resume.style.primaryColor);
    final accentColor = PdfColor.fromInt(resume.style.accentColor);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (context) {
          switch (resume.style.template) {
            case 'modern':
              return _buildModernTemplate(
                  resume, font, boldFont, primaryColor, accentColor);
            case 'creative':
              return _buildCreativeTemplate(
                  resume, font, boldFont, primaryColor, accentColor);
            default:
              return _buildMinimalTemplate(
                  resume, font, boldFont, primaryColor, accentColor);
          }
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}