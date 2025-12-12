import 'package:flutter/material.dart';

// HomeScreen bekommt Informationen von außen:
// - isDarkMode: ob aktuell Dark Mode aktiv ist
// - onThemeChanged: Funktion, die beim Switch ausgelöst wird

class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Archery Guide"),
        actions: [
          // Kleiner Bereich rechts in der AppBar für den Theme-Switch
          Row(
            children: [
              const Icon(Icons.light_mode),
              Switch(
                value: isDarkMode,
                onChanged: onThemeChanged, // ruft _toggleTheme in MyApp auf
              ),
              const Icon(Icons.dark_mode),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Abstand rund um den gesamten Inhalt
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              const Text(
                "Willkommen im Archery Guide",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                "Lerne die wichtigsten Bogenklassen kennen und halte deine eigenen Notizen zum Training fest.",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Button zur Info-Seite
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/info");
                },
                child: const Text("Infos zu Bogenklassen"),
              ),
              const SizedBox(height: 16),

              // Button zur Notizenseite
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/notes");
                },
                child: const Text("Trainings-Notizen"),
              ),
              const SizedBox(height: 16),

              // Button zur About-Seite
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/about");
                },
                child: const Text("Über diese App"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}