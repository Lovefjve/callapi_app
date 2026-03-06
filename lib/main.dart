import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = Colors.blue;
    final colorScheme = ColorScheme.fromSeed(seedColor: seed);

    return MaterialApp(
      title: 'TH3 - Book App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
  // use surface as scaffold background (background is deprecated)
  scaffoldBackgroundColor: colorScheme.surface,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.surface,
          foregroundColor: colorScheme.onSurface,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: colorScheme.onSurface),
        ),
        // Card theming left to default to avoid SDK type mismatches
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: colorScheme.surface,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
        textTheme: Typography.material2021().englishLike.copyWith(
          bodyMedium: const TextStyle(fontSize: 14.0),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
