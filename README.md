# Pomodoro Timer für macOS

Ein moderner Pomodoro Timer mit Widget-Unterstützung für macOS.

## Features

- ⏱️ Klassische Pomodoro-Technik (25/5/15 Minuten)
- 📊 Fortschrittsanzeige
- 🔔 Benachrichtigungen (geplant)
- 📱 macOS Widget für den Desktop
- 🎨 Moderne SwiftUI Oberfläche

## Projekt Setup in Xcode

### Schritt 1: Xcode Projekt erstellen

1. Öffne Xcode
2. **File > New > Project**
3. Wähle **macOS > App**
4. Projekteinstellungen:
   - Product Name: `PomodoroTimer`
   - Interface: `SwiftUI`
   - Language: `Swift`
   - Storage: Keine
   - Tests: Optional
5. Speichere das Projekt in diesem Ordner

### Schritt 2: Widget Extension hinzufügen

1. **File > New > Target**
2. Wähle **macOS > Widget Extension**
3. Name: `PomodoroWidget`
4. Aktiviere **Include Configuration Intent** (optional)
5. Aktiviere das Widget Target

### Schritt 3: App Group konfigurieren

1. Wähle das **PomodoroTimer** Target
2. Gehe zu **Signing & Capabilities**
3. Klicke **+ Capability** > **App Groups**
4. Füge hinzu: `group.com.ninaweber.pomodorotimer`
5. Wiederhole für das **PomodoroWidget** Target

### Schritt 4: Dateien importieren

Ziehe die bereits erstellten Dateien in dein Xcode Projekt:

**Shared (für beide Targets):**
- `Shared/PomodoroData.swift`
- `Shared/AppGroup.swift`

**PomodoroTimer:**
- `PomodoroTimer/PomodoroTimerApp.swift` (ersetze die generierte)
- `PomodoroTimer/Models/PomodoroTimer.swift`
- `PomodoroTimer/Views/ContentView.swift` (ersetze die generierte)

**PomodoroWidget:**
- Verwende die von Xcode generierten Dateien als Basis
- Passe sie an, um `PomodoroData` und `AppGroup` zu verwenden

### Schritt 5: Widget Code anpassen

Siehe die Kommentare in den Widget-Dateien für die Implementierung.

## Projektstruktur

```
├── PomodoroTimer/           # Haupt-App
│   ├── PomodoroTimerApp.swift
│   ├── Models/
│   │   └── PomodoroTimer.swift
│   └── Views/
│       └── ContentView.swift
├── PomodoroWidget/          # Widget Extension
│   ├── PomodoroWidget.swift
│   └── Views/
├── Shared/                  # Geteilter Code
│   ├── PomodoroData.swift
│   └── AppGroup.swift
└── README.md
```

## Verwendung

1. Starte die App
2. Klicke auf "Start" um einen Pomodoro zu beginnen
3. Das Widget zeigt den aktuellen Status an
4. Nach 4 Pomodoros gibt es eine lange Pause

## Technologien

- SwiftUI
- WidgetKit
- App Groups
- Combine

## Nächste Schritte

- [ ] Widget UI implementieren
- [ ] Benachrichtigungen hinzufügen
- [ ] Einstellungs-View
- [ ] Statistiken und Historie
- [ ] Sound-Optionen

## Lizenz

Dein Projekt - frei verwendbar!
