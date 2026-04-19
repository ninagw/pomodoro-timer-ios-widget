//
//  PomodoroTimer.swift
//  Pomodoro Timer
//
//  Timer business logic
//

import Foundation
import Combine

class PomodoroTimer: ObservableObject {
    @Published var session: PomodoroSession
    @Published var settings: PomodoroSettings
    
    private var timer: Timer?
    
    init() {
        self.session = AppGroup.loadSession()
        self.settings = AppGroup.loadSettings()
        
        // Clean up if timer expired
        if session.isRunning && session.remainingSeconds == 0 {
            completeCurrentPhase()
        }
    }
    
    func startTimer() {
        guard !session.isRunning else { return }
        
        let duration: Int
        switch session.phase {
        case .work:
            duration = settings.workDuration
        case .shortBreak:
            duration = settings.shortBreakDuration
        case .longBreak:
            duration = settings.longBreakDuration
        case .idle:
            session.phase = .work
            duration = settings.workDuration
        }
        
        session.startTime = Date()
        session.endTime = Date().addingTimeInterval(TimeInterval(duration))
        session.isRunning = true
        
        saveSession()
        startTimerLoop()
    }
    
    func pauseTimer() {
        session.isRunning = false
        timer?.invalidate()
        timer = nil
        saveSession()
    }
    
    func resetTimer() {
        session = .idle
        timer?.invalidate()
        timer = nil
        saveSession()
    }
    
    func skipToNextPhase() {
        completeCurrentPhase()
    }
    
    private func startTimerLoop() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            if self.session.remainingSeconds == 0 {
                self.completeCurrentPhase()
            }
            
            self.objectWillChange.send()
        }
    }
    
    private func completeCurrentPhase() {
        switch session.phase {
        case .work:
            session.completedPomodoros += 1
            if session.completedPomodoros % settings.pomodorosUntilLongBreak == 0 {
                session.phase = .longBreak
            } else {
                session.phase = .shortBreak
            }
        case .shortBreak, .longBreak:
            session.phase = .work
        case .idle:
            session.phase = .work
        }
        
        session.isRunning = false
        session.startTime = nil
        session.endTime = nil
        
        saveSession()
        sendNotification()
    }
    
    private func saveSession() {
        AppGroup.saveSession(session)
        reloadWidget()
    }
    
    private func reloadWidget() {
        #if canImport(WidgetKit)
        WidgetKit.WidgetCenter.shared.reloadAllTimelines()
        #endif
    }
    
    private func sendNotification() {
        // TODO: Implement notification
    }
}
