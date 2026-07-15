import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_identity_services_web/google_identity_services_web.dart'
    as gis;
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

  // This widget is the root of your application.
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
