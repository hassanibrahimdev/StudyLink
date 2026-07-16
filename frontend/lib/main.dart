import 'package:flutter/material.dart';
import 'package:study_link/core/app_theme.dart';
import 'package:study_link/core/injection_container.dart';
import 'package:study_link/router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "StudyLink",
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      routerConfig: appRouter,
      showPerformanceOverlay: true,
      debugShowCheckedModeBanner: false,
    );
  }
}
