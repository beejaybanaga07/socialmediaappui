import 'package:flutter/material.dart';
import 'package:socmed_app/theme/app_theme.dart';
import 'package:socmed_app/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SocMed App',
      debugShowCheckedModeBanner: false,
      // This pulls the static theme you defined in app_theme.dart
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}