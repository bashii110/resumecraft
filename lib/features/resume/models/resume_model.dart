import 'package:resumecraft/features/resume/models/personal_info.dart';
import 'package:resumecraft/features/resume/models/project.dart';
import 'package:resumecraft/features/resume/models/resume_style.dart';

import 'certifictaion.dart';
import 'education.dart';
import 'experience.dart';

class ResumeModel {
  final String id;
  final String title;
  final PersonalInfo personalInfo;
  final List<Education> education;
  final List<Experience> experience;
  final List<String> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final ResumeStyle style;
  final List<String> sectionOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  ResumeModel({
    required this.id,
    required this.title,
    required this.personalInfo,
    required this.education,
    required this.experience,
    required this.skills,
    required this.projects,
    required this.certifications,
    required this.style,
    required this.sectionOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ResumeModel.empty() {
    return ResumeModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Untitled Resume',
      personalInfo: PersonalInfo.empty(),
      education: [],
      experience: [],
      skills: [],
      projects: [],
      certifications: [],
      style: ResumeStyle.defaultStyle(),
      sectionOrder: ['personal', 'education', 'experience', 'skills', 'projects', 'certifications'],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'personalInfo': personalInfo.toJson(),
    'education': education.map((e) => e.toJson()).toList(),
    'experience': experience.map((e) => e.toJson()).toList(),
    'skills': skills,
    'projects': projects.map((e) => e.toJson()).toList(),
    'certifications': certifications.map((e) => e.toJson()).toList(),
    'style': style.toJson(),
    'sectionOrder': sectionOrder,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory ResumeModel.fromJson(Map<String, dynamic> json) => ResumeModel(
    id: json['id'],
    title: json['title'],
    personalInfo: PersonalInfo.fromJson(json['personalInfo']),
    education: (json['education'] as List).map((e) => Education.fromJson(e)).toList(),
    experience: (json['experience'] as List).map((e) => Experience.fromJson(e)).toList(),
    skills: List<String>.from(json['skills']),
    projects: (json['projects'] as List).map((e) => Project.fromJson(e)).toList(),
    certifications: (json['certifications'] as List).map((e) => Certification.fromJson(e)).toList(),
    style: ResumeStyle.fromJson(json['style']),
    sectionOrder: List<String>.from(json['sectionOrder']),
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
  );

  ResumeModel copyWith({
    String? id,
    String? title,
    PersonalInfo? personalInfo,
    List<Education>? education,
    List<Experience>? experience,
    List<String>? skills,
    List<Project>? projects,
    List<Certification>? certifications,
    ResumeStyle? style,
    List<String>? sectionOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ResumeModel(
    id: id ?? this.id,
    title: title ?? this.title,
    personalInfo: personalInfo ?? this.personalInfo,
    education: education ?? this.education,
    experience: experience ?? this.experience,
    skills: skills ?? this.skills,
    projects: projects ?? this.projects,
    certifications: certifications ?? this.certifications,
    style: style ?? this.style,
    sectionOrder: sectionOrder ?? this.sectionOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  int get completionPercentage {
    int total = 0, completed = 0;
    total += 30;
    if (personalInfo.fullName.isNotEmpty) completed += 10;
    if (personalInfo.email.isNotEmpty) completed += 10;
    if (personalInfo.phone.isNotEmpty) completed += 10;
    total += 20;
    if (education.isNotEmpty) completed += 20;
    total += 20;
    if (experience.isNotEmpty) completed += 20;
    total += 15;
    if (skills.isNotEmpty) completed += 15;
    total += 10;
    if (projects.isNotEmpty) completed += 10;
    total += 5;
    if (certifications.isNotEmpty) completed += 5;
    return ((completed / total) * 100).round();
  }
}
