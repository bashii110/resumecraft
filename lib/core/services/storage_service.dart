import 'package:hive_flutter/hive_flutter.dart';
import '../../features/resume/models/resume_model.dart';

class StorageService {
  static const String _resumeBoxName = 'resumes';
  static const String _settingsBoxName = 'settings';

  static Box<ResumeModel>? _resumeBox;
  static Box? _settingsBox;

  static Future<void> init() async {
    _resumeBox = await Hive.openBox<ResumeModel>(_resumeBoxName);
    _settingsBox = await Hive.openBox(_settingsBoxName);
  }

  // Resume operations
  static Future<void> saveResume(ResumeModel resume) async {
    if (_resumeBox == null) throw Exception('Storage not initialized');
    await _resumeBox!.put(resume.id, resume);
  }

  static Future<void> deleteResume(String id) async {
    if (_resumeBox == null) throw Exception('Storage not initialized');
    await _resumeBox!.delete(id);
  }

  static ResumeModel? getResume(String id) {
    if (_resumeBox == null) throw Exception('Storage not initialized');
    return _resumeBox!.get(id);
  }

  static List<ResumeModel> getAllResumes() {
    if (_resumeBox == null) throw Exception('Storage not initialized');
    return _resumeBox!.values.toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  static Future<ResumeModel> duplicateResume(ResumeModel resume) async {
    final newResume = resume.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: '${resume.title} (Copy)',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await saveResume(newResume);
    return newResume;
  }

  // Settings operations
  static Future<void> saveLastEditedResumeId(String id) async {
    if (_settingsBox == null) throw Exception('Storage not initialized');
    await _settingsBox!.put('lastEditedResumeId', id);
  }

  static String? getLastEditedResumeId() {
    if (_settingsBox == null) throw Exception('Storage not initialized');
    return _settingsBox!.get('lastEditedResumeId') as String?;
  }

  static Future<void> saveThemeMode(String mode) async {
    if (_settingsBox == null) throw Exception('Storage not initialized');
    await _settingsBox!.put('themeMode', mode);
  }

  static String getThemeMode() {
    if (_settingsBox == null) throw Exception('Storage not initialized');
    return _settingsBox!.get('themeMode', defaultValue: 'system') as String;
  }

  // Clear all data
  static Future<void> clearAll() async {
    await _resumeBox?.clear();
    await _settingsBox?.clear();
  }
}