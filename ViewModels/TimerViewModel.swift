import SwiftUI
import Combine

@MainActor
public final class TimerViewModel: ObservableObject {
    @Published public var timeRemaining: Int
    @Published public var isRunning: Bool = false
    @Published public var sessionType: SessionType = .focus
    
    public enum SessionType: String {
        case focus = "Focus Time"
        case shortBreak = "Short Break"
        case longBreak = "Long Break"
        
        var duration: Int {
            switch self {
            case .focus: return Constants.Timer.defaultFocusMinutes * 60
            case .shortBreak: return Constants.Timer.defaultShortBreakMinutes * 60
            case .longBreak: return Constants.Timer.defaultLongBreakMinutes * 60
            }
        }
    }
    
    private var timer: AnyCancellable?
    
    public init() {
        self.timeRemaining = SessionType.focus.duration
    }
    
    public var progress: Double {
        let total = Double(sessionType.duration)
        return 1.0 - (Double(timeRemaining) / total)
    }
    
    public var timeString: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    public func toggleTimer() {
        if isRunning {
            pause()
        } else {
            start()
        }
    }
    
    private func start() {
        isRunning = true
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.completeSession()
                }
            }
    }
    
    private func pause() {
        isRunning = false
        timer?.cancel()
    }
    
    public func reset() {
        pause()
        timeRemaining = sessionType.duration
    }
    
    public func switchSession(to type: SessionType) {
        pause()
        sessionType = type
        timeRemaining = type.duration
    }
    
    private func completeSession() {
        pause()
        // Haptic feedback
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        
        // Auto-switch logic could go here
        if sessionType == .focus {
            switchSession(to: .shortBreak)
        } else {
            switchSession(to: .focus)
        }
    }
}
