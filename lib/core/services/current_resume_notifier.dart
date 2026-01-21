import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resumecraft/core/services/storage_service.dart';

import '../../features/resume/models/education.dart';
import '../../features/resume/models/experience.dart';
import '../../features/resume/models/personal_info.dart';
import '../../features/resume/models/project.dart';
import '../../features/resume/models/resume_model.dart';
import '../../features/resume/models/resume_style.dart';

final currentResumeProvider = StateNotifierProvider<CurrentResumeNotifier, ResumeModel?>((ref) {
  return CurrentResumeNotifier();
});

class CurrentResumeNotifier extends StateNotifier<ResumeModel?> {
  CurrentResumeNotifier() : super(null);

  void setResume(ResumeModel resume) => state = resume;

  void createNewResume() {
    state = ResumeModel.empty();
    _save();
  }

  void updatePersonalInfo(PersonalInfo info) {
    if (state == null) return;
    state = state!.copyWith(personalInfo: info, updatedAt: DateTime.now());
    _save();
  }

  void updateTitle(String title) {
    if (state == null) return;
    state = state!.copyWith(title: title, updatedAt: DateTime.now());
    _save();
  }

  void addEducation(Education edu) {
    if (state == null) return;
    state = state!.copyWith(education: [...state!.education, edu], updatedAt: DateTime.now());
    _save();
  }

  void updateEducation(int index, Education edu) {
    if (state == null) return;
    final list = List<Education>.from(state!.education);
    list[index] = edu;
    state = state!.copyWith(education: list, updatedAt: DateTime.now());
    _save();
  }

  void deleteEducation(int index) {
    if (state == null) return;
    final list = List<Education>.from(state!.education)..removeAt(index);
    state = state!.copyWith(education: list, updatedAt: DateTime.now());
    _save();
  }

  void updateSkills(List<String> skills) {
    if (state == null) return;
    state = state!.copyWith(skills: skills, updatedAt: DateTime.now());
    _save();
  }

  void addExperience(Experience exp) {
    if (state == null) return;
    state = state!.copyWith(experience: [...state!.experience, exp], updatedAt: DateTime.now());
    _save();
  }

  void deleteExperience(int index) {
    if (state == null) return;
    final list = List<Experience>.from(state!.experience)..removeAt(index);
    state = state!.copyWith(experience: list, updatedAt: DateTime.now());
    _save();
  }

  void addProject(Project project) {
    if (state == null) return;
    state = state!.copyWith(projects: [...state!.projects, project], updatedAt: DateTime.now());
    _save();
  }

  void deleteProject(int index) {
    if (state == null) return;
    final list = List<Project>.from(state!.projects)..removeAt(index);
    state = state!.copyWith(projects: list, updatedAt: DateTime.now());
    _save();
  }

  void updateStyle(ResumeStyle style) {
    if (state == null) return;
    state = state!.copyWith(style: style, updatedAt: DateTime.now());
    _save();
  }

  Future<void> _save() async {
    if (state != null) await StorageService.saveResume(state!);
  }
}

final allResumesProvider = StateNotifierProvider<AllResumesNotifier, List<ResumeModel>>((ref) {
  return AllResumesNotifier();
});

class AllResumesNotifier extends StateNotifier<List<ResumeModel>> {
  AllResumesNotifier() : super([]) {
    loadResumes();
  }

  void loadResumes() => state = StorageService.getAllResumes();

  Future<void> deleteResume(String id) async {
    await StorageService.deleteResume(id);
    loadResumes();
  }
}
