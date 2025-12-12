import 'package:flutter/material.dart';

// Einfache statische Seite, die erklärt, was die App macht
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Über diese App"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                "Archery Guide",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                "Diese App wurde als Übungsprojekt in Flutter erstellt.",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                "Sie zeigt:\n"
                "- Navigation mit mehreren Seiten\n"
                "- Light- und Dark-Theme\n"
                "- Stateless und Stateful Widgets\n"
                "- Eine Notizenliste mit setState()",
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}