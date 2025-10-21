import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/cutting_section_page.dart';
import 'pages/floor_manager_page.dart';
import 'theme.dart';

/// The main entry point for the application.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SMO App',
      theme: ThemeData(
        scaffoldBackgroundColor: AppTheme.primaryBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppTheme.primaryColor,
          primary: AppTheme.primaryColor,
          secondary: AppTheme.secondaryBackground,
          error: AppTheme.error,
        ),
        textTheme: TextTheme(
          headlineLarge: AppTheme.headlineLarge(context),
          bodyMedium: AppTheme.bodyMedium(context),
          titleSmall: AppTheme.titleSmall(context),
        ),
        useMaterial3: true,
      ),
      // Define the routes for navigation
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/cuttingSection': (context) => const CuttingSectionPage(),
        '/floorManager': (context) => const FloorManagerPage(),
      },
    );
  }
}
