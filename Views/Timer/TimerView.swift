import SwiftUI

public struct TimerView: View {
    @StateObject private var viewModel = TimerViewModel()
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                VStack(spacing: 40) {
                    sessionTypeSelector
                    
                    ZStack {
                        ProgressRing(progress: viewModel.progress, color: ringColor)
                            .frame(width: 280, height: 280)
                        
                        VStack(spacing: 8) {
                            Text(viewModel.timeString)
                                .font(.system(size: 64, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .monospacedDigit()
                                .scaleEffect(viewModel.isRunning ? 1.05 : 1.0)
                                .animation(viewModel.isRunning ? .easeInOut(duration: 1.0).repeatForever(autoreverses: true) : .default, value: viewModel.isRunning)
                            
                            Text(viewModel.sessionType.rawValue)
                                .font(Theme.Typography.title3)
                                .foregroundColor(Theme.Colors.textSecondary)
                        }
                    }
                    
                    controlsSection
                }
                .padding()
            }
        }
    }
    
    private var sessionTypeSelector: some View {
        HStack(spacing: 12) {
            sessionButton(title: "Focus", type: .focus)
            sessionButton(title: "Short Break", type: .shortBreak)
            sessionButton(title: "Long Break", type: .longBreak)
        }
        .padding(.horizontal)
    }
    
    private func sessionButton(title: String, type: TimerViewModel.SessionType) -> some View {
        Button(action: {
            withAnimation {
                viewModel.switchSession(to: type)
            }
        }) {
            Text(title)
                .font(Theme.Typography.subheadline)
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(viewModel.sessionType == type ? Theme.Colors.glassBackground : Color.clear)
                .foregroundColor(viewModel.sessionType == type ? .white : Theme.Colors.textSecondary)
                .clipShape(Capsule())
        }
    }
    
    private var ringColor: Color {
        switch viewModel.sessionType {
        case .focus: return Theme.Colors.primaryAccent
        case .shortBreak: return Theme.Colors.success
        case .longBreak: return Theme.Colors.secondaryAccent
        }
    }
    
    private var controlsSection: some View {
        HStack(spacing: 30) {
            Button(action: {
                withAnimation { viewModel.reset() }
            }) {
                Image(systemName: "arrow.counterclockwise")
                    .font(.title2)
                    .foregroundColor(Theme.Colors.textSecondary)
                    .frame(width: 64, height: 64)
                    .background(Theme.Colors.glassBackground)
                    .clipShape(Circle())
            }
            
            Button(action: {
                withAnimation {
                    viewModel.toggleTimer()
                    let impact = UIImpactFeedbackGenerator(style: .light)
                    impact.impactOccurred()
                }
            }) {
                Image(systemName: viewModel.isRunning ? "pause.fill" : "play.fill")
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .frame(width: 80, height: 80)
                    .background(Theme.Gradients.primaryGradient)
                    .clipShape(Circle())
                    .shadow(color: Theme.Colors.primaryAccent.opacity(0.4), radius: 10, x: 0, y: 5)
            }
            
            // Placeholder for skip or settings
            Button(action: {
                // skip logic
            }) {
                Image(systemName: "forward.fill")
                    .font(.title2)
                    .foregroundColor(Theme.Colors.textSecondary)
                    .frame(width: 64, height: 64)
                    .background(Theme.Colors.glassBackground)
                    .clipShape(Circle())
            }
        }
    }
}

#Preview {
    TimerView()
}
