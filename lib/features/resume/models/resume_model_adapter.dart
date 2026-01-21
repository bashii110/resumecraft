// GENERATED CODE - DO NOT MODIFY BY HAND
// Run: flutter packages pub run build_runner build

// part of 'resume_model.dart';

import 'package:hive/hive.dart';
import 'package:resumecraft/features/resume/models/personal_info.dart';
import 'package:resumecraft/features/resume/models/project.dart';
import 'package:resumecraft/features/resume/models/resume_model.dart';
import 'package:resumecraft/features/resume/models/resume_style.dart';
import 'certifictaion.dart';
import 'education.dart';
import 'experience.dart';

class ResumeModelAdapter extends TypeAdapter<ResumeModel> {
  @override
  final int typeId = 0;

  @override
  ResumeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ResumeModel(
      id: fields[0] as String,
      title: fields[1] as String,
      personalInfo: fields[2] as PersonalInfo,
      education: (fields[3] as List).cast<Education>(),
      experience: (fields[4] as List).cast<Experience>(),
      skills: (fields[5] as List).cast<String>(),
      projects: (fields[6] as List).cast<Project>(),
      certifications: (fields[7] as List).cast<Certification>(),
      style: fields[8] as ResumeStyle,
      sectionOrder: (fields[9] as List).cast<String>(),
      createdAt: fields[10] as DateTime,
      updatedAt: fields[11] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ResumeModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.personalInfo)
      ..writeByte(3)
      ..write(obj.education)
      ..writeByte(4)
      ..write(obj.experience)
      ..writeByte(5)
      ..write(obj.skills)
      ..writeByte(6)
      ..write(obj.projects)
      ..writeByte(7)
      ..write(obj.certifications)
      ..writeByte(8)
      ..write(obj.style)
      ..writeByte(9)
      ..write(obj.sectionOrder)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ResumeModelAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}

class PersonalInfoAdapter extends TypeAdapter<PersonalInfo> {
  @override
  final int typeId = 1;

  @override
  PersonalInfo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PersonalInfo(
      fullName: fields[0] as String,
      email: fields[1] as String,
      phone: fields[2] as String,
      location: fields[3] as String,
      linkedin: fields[4] as String,
      github: fields[5] as String,
      website: fields[6] as String,
      summary: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PersonalInfo obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.fullName)
      ..writeByte(1)
      ..write(obj.email)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.location)
      ..writeByte(4)
      ..write(obj.linkedin)
      ..writeByte(5)
      ..write(obj.github)
      ..writeByte(6)
      ..write(obj.website)
      ..writeByte(7)
      ..write(obj.summary);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is PersonalInfoAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}

class EducationAdapter extends TypeAdapter<Education> {
  @override
  final int typeId = 2;

  @override
  Education read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Education(
      id: fields[0] as String,
      degree: fields[1] as String,
      institution: fields[2] as String,
      location: fields[3] as String,
      startDate: fields[4] as DateTime,
      endDate: fields[5] as DateTime?,
      isCurrently: fields[6] as bool,
      grade: fields[7] as String,
      description: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Education obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.degree)
      ..writeByte(2)
      ..write(obj.institution)
      ..writeByte(3)
      ..write(obj.location)
      ..writeByte(4)
      ..write(obj.startDate)
      ..writeByte(5)
      ..write(obj.endDate)
      ..writeByte(6)
      ..write(obj.isCurrently)
      ..writeByte(7)
      ..write(obj.grade)
      ..writeByte(8)
      ..write(obj.description);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is EducationAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}

class ExperienceAdapter extends TypeAdapter<Experience> {
  @override
  final int typeId = 3;

  @override
  Experience read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Experience(
      id: fields[0] as String,
      jobTitle: fields[1] as String,
      company: fields[2] as String,
      location: fields[3] as String,
      startDate: fields[4] as DateTime,
      endDate: fields[5] as DateTime?,
      isCurrently: fields[6] as bool,
      responsibilities: (fields[7] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Experience obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.jobTitle)
      ..writeByte(2)
      ..write(obj.company)
      ..writeByte(3)
      ..write(obj.location)
      ..writeByte(4)
      ..write(obj.startDate)
      ..writeByte(5)
      ..write(obj.endDate)
      ..writeByte(6)
      ..write(obj.isCurrently)
      ..writeByte(7)
      ..write(obj.responsibilities);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ExperienceAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}

class ProjectAdapter extends TypeAdapter<Project> {
  @override
  final int typeId = 4;

  @override
  Project read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Project(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      technologies: (fields[3] as List).cast<String>(),
      link: fields[4] as String,
      startDate: fields[5] as DateTime?,
      endDate: fields[6] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Project obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.technologies)
      ..writeByte(4)
      ..write(obj.link)
      ..writeByte(5)
      ..write(obj.startDate)
      ..writeByte(6)
      ..write(obj.endDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ProjectAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}

class CertificationAdapter extends TypeAdapter<Certification> {
  @override
  final int typeId = 5;

  @override
  Certification read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Certification(
      id: fields[0] as String,
      name: fields[1] as String,
      issuer: fields[2] as String,
      issueDate: fields[3] as DateTime,
      expiryDate: fields[4] as DateTime?,
      credentialId: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Certification obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.issuer)
      ..writeByte(3)
      ..write(obj.issueDate)
      ..writeByte(4)
      ..write(obj.expiryDate)
      ..writeByte(5)
      ..write(obj.credentialId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is CertificationAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}

class ResumeStyleAdapter extends TypeAdapter<ResumeStyle> {
  @override
  final int typeId = 6;

  @override
  ResumeStyle read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ResumeStyle(
      template: fields[0] as String,
      fontFamily: fields[1] as String,
      fontSize: fields[2] as double,
      primaryColor: fields[3] as int,
      accentColor: fields[4] as int,
      spacing: fields[5] as double,
    );
  }

  @override
  void write(BinaryWriter writer, ResumeStyle obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.template)
      ..writeByte(1)
      ..write(obj.fontFamily)
      ..writeByte(2)
      ..write(obj.fontSize)
      ..writeByte(3)
      ..write(obj.primaryColor)
      ..writeByte(4)
      ..write(obj.accentColor)
      ..writeByte(5)
      ..write(obj.spacing);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ResumeStyleAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}