# Archery App (app_einzelarbeit)

Eine Flutter-basierte Mobile-Anwendung zur Verwaltung und Information über verschiedene Bogenklassen im Bogenschießen. Die App bietet eine intuitive Benutzeroberfläche mit strukturierten Informationen und Verwaltungsfunktionen.

## Projektübersicht

Die Archery App ist ein Lernprojekt aus dem Kurs "Mobile Applikationsentwicklung" und demonstriert grundlegende Flutter-Konzepte wie:
- Navigationsstruktur mit mehreren Screens
- Stateless und Stateful Widgets
- Material Design UI-Komponenten

## Features

- **Home Screen**: Startseite mit Navigationsoptionen
- **Info Screen**: Detaillierte Informationen über verschiedene Bogenklassen (Blankbogen, Langbogen, Recurvebogen, Olympic Recurve, Compoundbogen)
- **Notes Screen**: Notizen und persönliche Einträge zum Bogenschießen
- **About Screen**: Informationen über die Anwendung und ihre Entwicklung

## Getting Started

### Voraussetzungen

Stelle sicher, dass folgende Komponenten installiert sind:

- **Flutter SDK** (Version 3.9.2 oder höher)
- **Dart SDK** (im Flutter SDK enthalten)
- **Android Studio** oder **Xcode** (für native Builds)
- **Chrome** oder **Microsoft Edge** (für Web-Entwicklung)

### Installation und Einrichtung

1. **Repository klonen** (falls noch nicht geschehen):
   ```bash
   git clone https://github.com/JenJen612/ArcheryApp.git
   cd ArcheryApp
   ```

2. **Dependencies installieren**:
   ```bash
   flutter pub get
   ```
   Dieser Befehl lädt alle benötigten Pakete herunter und installiert sie.

3. **Flutter Doctor ausführen** (optional, zur Diagnose):
   ```bash
   flutter doctor
   ```

4. **App ausführen**:

   **Auf Chrome (Web):**
   ```bash
   flutter run -d chrome
   ```

   **Auf Android-Emulator:**
   ```bash
   flutter run -d emulator-5554
   ```

   **Auf einem physischen Gerät:**
   ```bash
   flutter run
   ```

## Abhängigkeiten (Dependencies)

### Production Dependencies

| Paket | Version | Beschreibung |
|-------|---------|-------------|
| **flutter** | SDK | Flutter Framework für UI-Entwicklung |
| **cupertino_icons** | ^1.0.8 | iOS-style Icons für iOS und Android Interfaces |

### Development Dependencies

| Paket | Version | Beschreibung |
|-------|---------|-------------|
| **flutter_test** | SDK | Testing Framework für Flutter Widgets |
| **flutter_lints** | ^5.0.0 | Linting-Regeln für Best Practices und Code-Qualität |

### Environment

- **Dart SDK**: ^3.9.2

Die genaue Versionsauflistung und weitere Abhängigkeiten (Transitive Dependencies) findest du in `pubspec.yaml` und `pubspec.lock`.

## Projektstruktur

```
lib/
├── main.dart              # Einstiegspunkt der Anwendung
├── my_app.dart            # App-Konfiguration und Material-Setup
└── Screens/
    ├── home_screen.dart   # Startseite
    ├── info_screen.dart   # Bogenklassen-Information
    ├── notes_screen.dart  # Notizen-Verwaltung
    └── about_screen.dart  # Über-Seite
```

## Entwicklung

### Code-Stil und Linting

Das Projekt verwendet `flutter_lints` für Kodierungsstandards. Führe folgendes aus, um Linting-Warnungen zu prüfen:

```bash
flutter analyze
```

Um automatische Fixes anzuwenden:
```bash
dart fix --apply
```

### Code formatieren

Formatiere den Code konsistent mit Dart-Standards:
```bash
flutter format lib/
```

## Testen

Führe die Unit- und Widget-Tests aus:

```bash
flutter test
```

## Build für Produktion

### Web-Build:
```bash
flutter build web
```

### Android-Build:
```bash
flutter build apk
```

### iOS-Build:
```bash
flutter build ios
```

## Ressourcen und Dokumentation

- [Flutter Dokumentation](https://docs.flutter.dev/)
- [Dart Dokumentation](https://dart.dev/guides)
- [Material Design Guidelines](https://material.io/design)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## Lizenz

Dieses Projekt ist Teil eines Lernprojekts und steht unter der MIT-Lizenz (oder einer anderen von dir gewählten Lizenz).

## Autor

Entwickelt als Einzelarbeit für den Kurs "Mobile Applikationsentwicklung" an der Fachhochschule des BFI Wien.
