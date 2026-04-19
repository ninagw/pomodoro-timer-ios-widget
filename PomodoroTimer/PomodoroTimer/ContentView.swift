//
//  ContentView.swift
//  Pomodoro Timer
//
//  Main app view
//

import SwiftUI

struct ContentView: View {
    @StateObject private var pomodoroTimer = PomodoroTimer()
    
    var body: some View {
        VStack(spacing: 30) {
            // Phase indicator
            Text(phaseText)
                .font(.title2)
                .foregroundColor(.secondary)
            
            // Timer display
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 20)
                    .frame(width: 250, height: 250)
                
                Circle()
                    .trim(from: 0, to: pomodoroTimer.session.progress)
                    .stroke(phaseColor, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                    .frame(width: 250, height: 250)
                    .rotationEffect(.degrees(-90))
                    .animation(.linear, value: pomodoroTimer.session.progress)
                
                VStack {
                    Text(timeString)
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .monospacedDigit()
                    
                    Text("\(pomodoroTimer.session.completedPomodoros) Pomodoros")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // Controls
            HStack(spacing: 20) {
                if pomodoroTimer.session.isRunning {
                    Button(action: { pomodoroTimer.pauseTimer() }) {
                        Label("Pause", systemImage: "pause.fill")
                            .frame(width: 120)
                    }
                    .buttonStyle(.borderedProminent)
                } else {
                    Button(action: { pomodoroTimer.startTimer() }) {
                        Label("Start", systemImage: "play.fill")
                            .frame(width: 120)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(phaseColor)
                }
                
                Button(action: { pomodoroTimer.resetTimer() }) {
                    Label("Reset", systemImage: "arrow.counterclockwise")
                }
                .buttonStyle(.bordered)
                
                Button(action: { pomodoroTimer.skipToNextPhase() }) {
                    Label("Skip", systemImage: "forward.fill")
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .frame(minWidth: 400, minHeight: 500)
    }
    
    private var phaseText: String {
        switch pomodoroTimer.session.phase {
        case .work: return "Arbeitszeit"
        case .shortBreak: return "Kurze Pause"
        case .longBreak: return "Lange Pause"
        case .idle: return "Bereit zu starten"
        }
    }
    
    private var phaseColor: Color {
        switch pomodoroTimer.session.phase {
        case .work: return .red
        case .shortBreak: return .green
        case .longBreak: return .blue
        case .idle: return .gray
        }
    }
    
    private var timeString: String {
        let seconds = pomodoroTimer.session.remainingSeconds
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
}

#Preview {
    ContentView()
}
