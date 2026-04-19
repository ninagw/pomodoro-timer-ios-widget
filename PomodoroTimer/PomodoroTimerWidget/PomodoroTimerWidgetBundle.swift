//
//  PomodoroTimerWidgetBundle.swift
//  PomodoroTimerWidget
//
//  Created by Nina Weber on 19.04.26.
//

import WidgetKit
import SwiftUI

@main
struct PomodoroTimerWidgetBundle: WidgetBundle {
    var body: some Widget {
        PomodoroTimerWidget()
        PomodoroTimerWidgetControl()
    }
}
