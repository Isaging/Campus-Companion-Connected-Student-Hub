import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';

/// Shared Midterm Campus Companion seed color (CvSU Forest Green).
/// Change this single color if your Midterm theme used a different seed.
const Color kCampusSeedColor = Color(0xFF1B5E20);

void main() {
  runApp(const CampusCompanionApp());
}

/// Root widget for Campus Companion: Connected Student Hub.
///
/// Navigation design (Lab 5): Uses a single root Flutter [Navigator] provided
/// by [MaterialApp] with built-in [MaterialPageRoute] transitions (no nested
/// Navigator and no third-party navigation package).
class CampusCompanionApp extends StatelessWidget {
  const CampusCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: kCampusSeedColor,
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'Campus Companion: Connected Student Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
