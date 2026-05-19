//
//  AppGroup.swift
//  Pomodoro Timer
//
//  App Group configuration for sharing data
//

import Foundation

enum AppGroup {
    static let identifier = "group.com.ninaweber.PomodoroTimer2026"
    
    static var userDefaults: UserDefaults {
        UserDefaults(suiteName: identifier) ?? .standard
    }
    
    // Keys for storing data
    enum Keys {
        static let currentSession = "currentSession"
        static let settings = "settings"
    }
}

extension AppGroup {
    static func saveSession(_ session: PomodoroSession) {
        if let encoded = try? JSONEncoder().encode(session) {
            userDefaults.set(encoded, forKey: Keys.currentSession)
        }
    }
    
    static func loadSession() -> PomodoroSession {
        guard let data = userDefaults.data(forKey: Keys.currentSession),
              let session = try? JSONDecoder().decode(PomodoroSession.self, from: data) else {
            return .idle
        }
        return session
    }
    
    static func saveSettings(_ settings: PomodoroSettings) {
        if let encoded = try? JSONEncoder().encode(settings) {
            userDefaults.set(encoded, forKey: Keys.settings)
        }
    }
    
    static func loadSettings() -> PomodoroSettings {
        guard let data = userDefaults.data(forKey: Keys.settings),
              let settings = try? JSONDecoder().decode(PomodoroSettings.self, from: data) else {
            return PomodoroSettings()
        }
        return settings
    }
}
