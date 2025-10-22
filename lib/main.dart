import 'package:flutter/material.dart';
import 'package:maxfinderapp/core/config/theme/app_theme.dart';
import 'package:maxfinderapp/features/max_finder/presentation/pages/max_finder_page.dart'; // Changed import
import 'package:maxfinderapp/core/config/dependency_injection.dart' as di;

Future<void> main() async {
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MaxFinder',
      theme: AppTheme().getTheme(),
      home: const MaxFinderPage(), // Changed to MaxFinderPage
      debugShowCheckedModeBanner: false,
    );
  }
}
