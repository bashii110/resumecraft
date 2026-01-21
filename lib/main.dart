import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'features/home/screens/home_screen.dart';
import 'features/resume/models/resume_model_adapter.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(ResumeModelAdapter());
  Hive.registerAdapter(PersonalInfoAdapter());
  Hive.registerAdapter(EducationAdapter());
  Hive.registerAdapter(ExperienceAdapter());
  Hive.registerAdapter(ProjectAdapter());
  Hive.registerAdapter(CertificationAdapter());
  Hive.registerAdapter(ResumeStyleAdapter());

  // Initialize storage
  await StorageService.init();

  runApp(const ProviderScope(child: ResumeCraftApp()));
}

class ResumeCraftApp extends ConsumerWidget {
  const ResumeCraftApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'ResumeCraft',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );

  }
}