//
//  PomodoroWidget.swift
//  PomodoroWidget
//
//  Widget Implementation Template
//  Füge diesen Code in deine Widget Extension ein, nachdem du sie in Xcode erstellt hast
//

import WidgetKit
import SwiftUI

// MARK: - Timeline Provider

struct PomodoroProvider: TimelineProvider {
    func placeholder(in context: Context) -> PomodoroEntry {
        PomodoroEntry(date: Date(), session: .idle)
    }

    func getSnapshot(in context: Context, completion: @escaping (PomodoroEntry) -> ()) {
        let session = AppGroup.loadSession()
        let entry = PomodoroEntry(date: Date(), session: session)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let session = AppGroup.loadSession()
        let currentDate = Date()
        
        var entries: [PomodoroEntry] = []
        
        if session.isRunning {
            // Update every minute while running
            for minuteOffset in 0..<60 {
                let entryDate = Calendar.current.date(byAdding: .minute, value: minuteOffset, to: currentDate)!
                let entry = PomodoroEntry(date: entryDate, session: session)
                entries.append(entry)
            }
        } else {
            // Just one entry if not running
            let entry = PomodoroEntry(date: currentDate, session: session)
            entries.append(entry)
        }
        
        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

// MARK: - Timeline Entry

struct PomodoroEntry: TimelineEntry {
    let date: Date
    let session: PomodoroSession
}

// MARK: - Widget Views

struct SmallWidgetView: View {
    let entry: PomodoroEntry
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: 8)
            
            Circle()
                .trim(from: 0, to: entry.session.progress)
                .stroke(phaseColor, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                .rotationEffect(.degrees(-90))
            
            VStack(spacing: 4) {
                Text(timeString)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .monospacedDigit()
                
                Image(systemName: phaseIcon)
                    .font(.caption)
                    .foregroundColor(phaseColor)
            }
        }
        .padding()
    }
    
    private var phaseColor: Color {
        switch entry.session.phase {
        case .work: return .red
        case .shortBreak: return .green
        case .longBreak: return .blue
        case .idle: return .gray
        }
    }
    
    private var phaseIcon: String {
        switch entry.session.phase {
        case .work: return "brain.head.profile"
        case .shortBreak: return "cup.and.saucer"
        case .longBreak: return "powersleep"
        case .idle: return "play.circle"
        }
    }
    
    private var timeString: String {
        let seconds = entry.session.remainingSeconds
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
}

struct MediumWidgetView: View {
    let entry: PomodoroEntry
    
    var body: some View {
        HStack(spacing: 20) {
            // Progress circle
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 10)
                    .frame(width: 100, height: 100)
                
                Circle()
                    .trim(from: 0, to: entry.session.progress)
                    .stroke(phaseColor, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .frame(width: 100, height: 100)
                    .rotationEffect(.degrees(-90))
                
                VStack(spacing: 2) {
                    Text(timeString)
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .monospacedDigit()
                    
                    Image(systemName: phaseIcon)
                        .font(.caption)
                        .foregroundColor(phaseColor)
                }
            }
            
            // Info
            VStack(alignment: .leading, spacing: 8) {
                Text(phaseText)
                    .font(.headline)
                    .foregroundColor(phaseColor)
                
                Text("\(entry.session.completedPomodoros) Pomodoros heute")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                if entry.session.isRunning {
                    HStack {
                        Image(systemName: "circle.fill")
                            .font(.system(size: 8))
                            .foregroundColor(.green)
                        Text("Läuft")
                            .font(.caption)
                    }
                } else {
                    Text("Pausiert")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding()
    }
    
    private var phaseColor: Color {
        switch entry.session.phase {
        case .work: return .red
        case .shortBreak: return .green
        case .longBreak: return .blue
        case .idle: return .gray
        }
    }
    
    private var phaseIcon: String {
        switch entry.session.phase {
        case .work: return "brain.head.profile"
        case .shortBreak: return "cup.and.saucer"
        case .longBreak: return "powersleep"
        case .idle: return "play.circle"
        }
    }
    
    private var phaseText: String {
        switch entry.session.phase {
        case .work: return "Arbeitszeit"
        case .shortBreak: return "Kurze Pause"
        case .longBreak: return "Lange Pause"
        case .idle: return "Bereit"
        }
    }
    
    private var timeString: String {
        let seconds = entry.session.remainingSeconds
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
}

// MARK: - Widget Configuration

struct PomodoroWidget: Widget {
    let kind: String = "PomodoroWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: PomodoroProvider()) { entry in
            PomodoroWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Pomodoro Timer")
        .description("Behalte deinen Pomodoro Timer im Blick")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct PomodoroWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    var entry: PomodoroProvider.Entry

    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(entry: entry)
        case .systemMedium:
            MediumWidgetView(entry: entry)
        default:
            SmallWidgetView(entry: entry)
        }
    }
}

// MARK: - Preview

#Preview(as: .systemSmall) {
    PomodoroWidget()
} timeline: {
    PomodoroEntry(date: .now, session: .idle)
    PomodoroEntry(date: .now, session: PomodoroSession(
        phase: .work,
        startTime: Date(),
        endTime: Date().addingTimeInterval(15 * 60),
        isRunning: true,
        completedPomodoros: 2
    ))
}
