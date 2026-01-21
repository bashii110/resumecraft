import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/certifictaion.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/personal_info.dart';
import '../models/project.dart';
import '../models/resume_model.dart';
import '../../../core/services/storage_service.dart';
import '../models/resume_style.dart';

// Current resume being edited
final currentResumeProvider =
StateNotifierProvider<CurrentResumeNotifier, ResumeModel?>((ref) {
  return CurrentResumeNotifier();
});

class CurrentResumeNotifier extends StateNotifier<ResumeModel?> {
  CurrentResumeNotifier() : super(null) {
    _loadLastEditedResume();
  }

  Future<void> _loadLastEditedResume() async {
    final lastId = StorageService.getLastEditedResumeId();
    if (lastId != null) {
      final resume = StorageService.getResume(lastId);
      if (resume != null) {
        state = resume;
      }
    }
  }

  void setResume(ResumeModel resume) {
    state = resume;
    StorageService.saveLastEditedResumeId(resume.id);
  }

  void createNewResume() {
    final newResume = ResumeModel.empty();
    state = newResume;
    saveResume();
  }

  void updatePersonalInfo(PersonalInfo info) {
    if (state == null) return;
    state = state!.copyWith(
      personalInfo: info,
      updatedAt: DateTime.now(),
    );
    saveResume();
  }

  void addEducation(Education education) {
    if (state == null) return;
    state = state!.copyWith(
      education: [...state!.education, education],
      updatedAt: DateTime.now(),
    );
    saveResume();
  }

  void updateEducation(int index, Education education) {
    if (state == null) return;
    final list = List<Education>.from(state!.education);
    list[index] = education;
    state = state!.copyWith(education: list, updatedAt: DateTime.now());
    saveResume();
  }

  void deleteEducation(int index) {
    if (state == null) return;
    final list = List<Education>.from(state!.education);
    list.removeAt(index);
    state = state!.copyWith(education: list, updatedAt: DateTime.now());
    saveResume();
  }

  void addExperience(Experience experience) {
    if (state == null) return;
    state = state!.copyWith(
      experience: [...state!.experience, experience],
      updatedAt: DateTime.now(),
    );
    saveResume();
  }

  void updateExperience(int index, Experience experience) {
    if (state == null) return;
    final list = List<Experience>.from(state!.experience);
    list[index] = experience;
    state = state!.copyWith(experience: list, updatedAt: DateTime.now());
    saveResume();
  }

  void deleteExperience(int index) {
    if (state == null) return;
    final list = List<Experience>.from(state!.experience);
    list.removeAt(index);
    state = state!.copyWith(experience: list, updatedAt: DateTime.now());
    saveResume();
  }

  void updateSkills(List<String> skills) {
    if (state == null) return;
    state = state!.copyWith(skills: skills, updatedAt: DateTime.now());
    saveResume();
  }

  void addProject(Project project) {
    if (state == null) return;
    state = state!.copyWith(
      projects: [...state!.projects, project],
      updatedAt: DateTime.now(),
    );
    saveResume();
  }

  void updateProject(int index, Project project) {
    if (state == null) return;
    final list = List<Project>.from(state!.projects);
    list[index] = project;
    state = state!.copyWith(projects: list, updatedAt: DateTime.now());
    saveResume();
  }

  void deleteProject(int index) {
    if (state == null) return;
    final list = List<Project>.from(state!.projects);
    list.removeAt(index);
    state = state!.copyWith(projects: list, updatedAt: DateTime.now());
    saveResume();
  }

  void addCertification(Certification certification) {
    if (state == null) return;
    state = state!.copyWith(
      certifications: [...state!.certifications, certification],
      updatedAt: DateTime.now(),
    );
    saveResume();
  }

  void updateCertification(int index, Certification certification) {
    if (state == null) return;
    final list = List<Certification>.from(state!.certifications);
    list[index] = certification;
    state = state!.copyWith(certifications: list, updatedAt: DateTime.now());
    saveResume();
  }

  void deleteCertification(int index) {
    if (state == null) return;
    final list = List<Certification>.from(state!.certifications);
    list.removeAt(index);
    state = state!.copyWith(certifications: list, updatedAt: DateTime.now());
    saveResume();
  }

  void updateStyle(ResumeStyle style) {
    if (state == null) return;
    state = state!.copyWith(style: style, updatedAt: DateTime.now());
    saveResume();
  }

  void updateSectionOrder(List<String> order) {
    if (state == null) return;
    state = state!.copyWith(sectionOrder: order, updatedAt: DateTime.now());
    saveResume();
  }

  void updateTitle(String title) {
    if (state == null) return;
    state = state!.copyWith(title: title, updatedAt: DateTime.now());
    saveResume();
  }

  Future<void> saveResume() async {
    if (state != null) {
      await StorageService.saveResume(state!);
    }
  }
}

// All resumes list provider
final allResumesProvider = StateNotifierProvider<AllResumesNotifier, List<ResumeModel>>((ref) {
  return AllResumesNotifier();
});

class AllResumesNotifier extends StateNotifier<List<ResumeModel>> {
  AllResumesNotifier() : super([]) {
    loadResumes();
  }

  void loadResumes() {
    state = StorageService.getAllResumes();
  }

  Future<void> deleteResume(String id) async {
    await StorageService.deleteResume(id);
    loadResumes();
  }

  Future<ResumeModel> duplicateResume(ResumeModel resume) async {
    final newResume = await StorageService.duplicateResume(resume);
    loadResumes();
    return newResume;
  }
}