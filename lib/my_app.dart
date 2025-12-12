import 'package:flutter/material.dart';
import 'Screens/home_screen.dart';
import 'Screens/info_screen.dart';
import 'Screens/notes_screen.dart';
import 'Screens/about_screen.dart';

// MyApp ist Stateful, weil wir hier das aktuelle Theme (hell/dunkel) speichern
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Speichert, ob aktuell Light oder Dark Mode aktiv ist
  ThemeMode _themeMode = ThemeMode.light;

  // Diese Funktion wird aufgerufen, wenn der Switch im HomeScreen geändert wird
  void _toggleTheme(bool isDarkModeOn) {
  setState(() {
    if (isDarkModeOn) {
      _themeMode = ThemeMode.dark;  // Wenn Switch an → Dunkelmodus
    } else {
      _themeMode = ThemeMode.light; // Wenn Switch aus → Hellmodus
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Archery Guide",

      // Helles Theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
      ),

      // Dunkles Theme
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
      ),

      // Hier wird eingestellt, ob hell oder dunkel verwendet wird
      themeMode: _themeMode,

      // Startseite der App
      initialRoute: "/home",

      // Seiten
      routes: {
        "/home": (context) => HomeScreen(
              isDarkMode: _themeMode == ThemeMode.dark,
              onThemeChanged: _toggleTheme,
            ),
        "/info": (context) => const InfoScreen(),
        "/notes": (context) => const NotesScreen(),
        "/about": (context) => const AboutScreen(),
      },
    );
  }
}