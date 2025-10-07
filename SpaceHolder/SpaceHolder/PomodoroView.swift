//
//  PomodoroView.swift
//  SpaceHolder
//
//  Created by tester on 10/3/25.
//

import SwiftUI
import Combine

// MARK: - Session Type
enum SessionType {
    case work
    case shortBreak
    case longBreak
    
    var duration: Int {
        switch self {
        case .work: return 25 * 60
        case .shortBreak: return 5 * 60
        case .longBreak: return 15 * 60
        }
    }
    
    var title: String {
        switch self {
        case .work: return "Focus Time"
        case .shortBreak: return "Short Break"
        case .longBreak: return "Long Break"
        }
    }
    
    var color: Color {
        switch self {
        case .work: return .red
        case .shortBreak: return .green
        case .longBreak: return .blue
        }
    }
}

// MARK: - View Model
class PomodoroViewModel: ObservableObject {
    @Published var timeRemaining: Int
    @Published var isActive = false
    @Published var sessionType: SessionType = .work
    @Published var completedPomodoros = 0
    
    private var timer: AnyCancellable?
    
    init() {
        self.timeRemaining = SessionType.work.duration
    }
    
    var timeString: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var progress: CGFloat {
        let totalTime = Double(sessionType.duration)
        let remaining = Double(timeRemaining)
        return CGFloat(remaining / totalTime)
    }
    
    func toggleTimer() {
        isActive.toggle()
        
        if isActive {
            startTimer()
        } else {
            stopTimer()
        }
    }
    
    func resetTimer() {
        stopTimer()
        isActive = false
        timeRemaining = sessionType.duration
    }
    
    func skipSession() {
        stopTimer()
        isActive = false
        sessionComplete()
    }
    
    private func startTimer() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.timerTick()
            }
    }
    
    private func stopTimer() {
        timer?.cancel()
        timer = nil
    }
    
    private func timerTick() {
        if timeRemaining > 0 {
            timeRemaining -= 1
        } else {
            sessionComplete()
        }
    }
    
    private func sessionComplete() {
        stopTimer()
        isActive = false
        
        if sessionType == .work {
            completedPomodoros += 1
            sessionType = (completedPomodoros % 4 == 0) ? .longBreak : .shortBreak
        } else {
            sessionType = .work
        }
        
        timeRemaining = sessionType.duration
    }
}

// MARK: - Pomodoro View
struct PomodoroView: View {
    @StateObject private var viewModel = PomodoroViewModel()
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    viewModel.sessionType.color.opacity(0.3),
                    viewModel.sessionType.color.opacity(0.1)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                // Header
                HeaderView(
                    sessionType: viewModel.sessionType,
                    pomodoroCount: viewModel.completedPomodoros
                )
                
                Spacer()
                
                // Timer Display
                TimerView(
                    timeString: viewModel.timeString,
                    progress: viewModel.progress,
                    color: viewModel.sessionType.color
                )
                
                Spacer()
                
                // Control Buttons
                ControlButtonsView(
                    isActive: viewModel.isActive,
                    accentColor: viewModel.sessionType.color,
                    onReset: viewModel.resetTimer,
                    onToggle: viewModel.toggleTimer,
                    onSkip: viewModel.skipSession
                )
            }
        }
    }
}

#Preview {
    PomodoroView()
}
