import 'package:flutter/material.dart';

// InfoScreen ist Stateless, da nur statischer Text angezeigt wird
class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  // Hilfsfunktion, um für jede Bogenklasse einen Card-Block zu bauen
  Widget _buildBowSection({
    required String title,
    required String description,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8), // äüßerer Abstand zwischen den Cards
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Text ist linksbündig
          children: [
            // Titel der Bogenklasse
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            // Beschreibungstext der Bogenklasse
            Text(description),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bogenklassen"),
      ),
      body: SingleChildScrollView(
        // Scrollbar für längere Texte
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hier findest du eine kurze Übersicht über verschiedene Bogenklassen im Bogenschießen.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // Mehrere Bogenklassen, alle mit der selben Hilfsfunktion erstellt
            _buildBowSection(
              title: "Blankbogen",
              description:
                  "Der Blankbogen wird ohne Visier und ohne Stabilisatoren geschossen. "
                  "Er ist minimalistisch und eignet sich gut, um Grundlagen wie Ankerpunkt "
                  "und Körperhaltung zu trainieren.",
            ),
            _buildBowSection(
              title: "Langbogen",
              description:
                  "Der Langbogen hat eine lange, schlichte Form und erinnert an traditionelle "
                  "Bögen aus der Geschichte. Er wird meist ohne technische Hilfsmittel geschossen "
                  "und erfordert ein gutes Gefühl für den Schussablauf.",
            ),
            _buildBowSection(
              title: "Recurvebogen",
              description:
                  "Der Recurvebogen hat geschwungene (recurved) Wurfarme, die mehr Energie speichern. "
                  "Er kann mit oder ohne Visier geschossen werden und ist sehr verbreitet im Training "
                  "und in Vereinen.",
            ),
            _buildBowSection(
              title: "Olympic Recurve",
              description:
                  "Der Olympic Recurve ist ein Recurvebogen mit Visier, Stabilisatoren und weiteren "
                  "Hilfsmitteln. Er wird bei den Olympischen Spielen verwendet. Hier steht sehr "
                  "präzises und wiederholbares Schießen im Vordergrund.",
            ),
            _buildBowSection(
              title: "Compoundbogen",
              description:
                  "Der Compoundbogen verwendet Rollen oder Cams, um den Zug zu erleichtern. "
                  "Dadurch kann der Schütze im Vollauszug entspannter halten und sehr präzise zielen. "
                  "Compoundbögen werden oft im 3D- und Feldbogenbereich sowie auf Scheibe geschossen.",
            ),
            const SizedBox(height: 16),

            // Button zurück
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // geht zur vorherigen Seite zurück
              },
              child: const Text("Zurück zur Startseite"),
            ),
          ],
        ),
      ),
    );
  }
}