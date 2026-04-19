//
//  PomodoroData.swift
//  Pomodoro Timer
//
//  Shared data model between app and widget
//

import Foundation

enum PomodoroPhase: String, Codable {
    case work
    case shortBreak
    case longBreak
    case idle
}

struct PomodoroSession: Codable {
    var phase: PomodoroPhase
    var startTime: Date?
    var endTime: Date?
    var isRunning: Bool
    var completedPomodoros: Int
    
    var remainingSeconds: Int {
        guard let endTime = endTime else { return 0 }
        let remaining = Int(endTime.timeIntervalSince(Date()))
        return max(0, remaining)
    }
    
    var progress: Double {
        guard let startTime = startTime, let endTime = endTime else { return 0 }
        let total = endTime.timeIntervalSince(startTime)
        let elapsed = Date().timeIntervalSince(startTime)
        return min(1.0, max(0.0, elapsed / total))
    }
    
    static var idle: PomodoroSession {
        PomodoroSession(phase: .idle, startTime: nil, endTime: nil, isRunning: false, completedPomodoros: 0)
    }
}

struct PomodoroSettings: Codable {
    var workDuration: Int = 25 * 60 // 25 Minuten
    var shortBreakDuration: Int = 5 * 60 // 5 Minuten
    var longBreakDuration: Int = 15 * 60 // 15 Minuten
    var pomodorosUntilLongBreak: Int = 4
}
