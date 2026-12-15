import 'package:material_ui/material_ui.dart';

const Color snowTrackBackground = Color(0xFF0B1118);
const Color snowTrackSurface = Color(0xFF151F29);
const Color snowTrackAccent = Color(0xFF9ED7F5);

final ThemeData snowTrackTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: snowTrackAccent,
    brightness: Brightness.dark,
    surface: snowTrackSurface,
  ),
  scaffoldBackgroundColor: snowTrackBackground,
  appBarTheme: const AppBarTheme(
    backgroundColor: snowTrackBackground,
    foregroundColor: Colors.white,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    ),
  ),
  cardTheme: CardThemeData(
    color: snowTrackSurface,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),
);
