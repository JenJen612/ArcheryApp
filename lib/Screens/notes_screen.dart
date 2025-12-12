import 'package:flutter/material.dart';

// NotesScreen: hier werden Trainingsnotizen verwaltet
class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  // Controller für das Textfeld
  final TextEditingController _controller = TextEditingController();

  // Liste speichert alle eingegebenen Notizen
  final List<String> _notes = [];

  // Fügt eine neue Notiz hinzu, wenn Text nicht leer ist
  void _addNote() {
    final text = _controller.text
        .trim(); // trim() entfernt Leerzeichen vorne/hinten

    if (text.isEmpty) {
      // Wenn nichts eingegeben wurde, passiert nichts
      return;
    }

    setState(() {
      // setState: sagt Flutter, dass sich Daten geändert haben → UI wird neu gezeichnet
      _notes.add(text);
      _controller.clear(); // Textfeld leeren
    });
  }

  // Entfernt eine Notiz an der Stelle "index"
  void _removeNoteAt(int index) {
    setState(() {
      _notes.removeAt(index);
    });
  }

  @override
  void dispose() {
    // Controller freigeben, wenn der Screen geschlossen wird
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trainings-Notizen")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Hier kannst du kurze Notizen zu deinem Bogentraining speichern, "
              "z.B. Technik-Tipps, Distanzen oder Ziele.",
            ),
            const SizedBox(height: 16),

            // Eingabefeld für neue Notiz
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Neue Notiz",
                hintText:
                    "z.B. 'Heute 30 Pfeile auf 18m, Fokus auf Ankerpunkt'",
                border: UnderlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Button zum Hinzufügen der Notiz
            ElevatedButton(
              onPressed: _addNote,
              child: const Text("Notiz hinzufügen"),
            ),
            const SizedBox(height: 16),

            // Expanded: nimmt den restlichen Platz für die Liste ein
            Expanded(
              child: Builder(
                builder: (context) {
                  // Wenn Liste leer ist
                  if (_notes.isEmpty) {
                    return Center(
                      child: Text(
                        "Noch keine Notizen vorhanden.\nFüge oben deine erste Notiz hinzu.",
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  // Wenn Notizen vorhanden sind
                  else {
                    return ListView.builder( //Scrollbare Liste
                      itemCount: _notes.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(_notes[index]),
                            trailing: IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () => _removeNoteAt(index),
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
