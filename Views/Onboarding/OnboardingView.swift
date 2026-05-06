import SwiftUI

public struct OnboardingView: View {
    @ObservedObject var environment: AppEnvironment
    @State private var currentStep = 0
    @State private var isAnimating = false
    
    private let steps = [
        OnboardingStep(
            title: "Unlock Your Potential",
            description: "NovaFlow combines AI and proven focus techniques to help you study smarter, not harder.",
            icon: "brain.head.profile"
        ),
        OnboardingStep(
            title: "AI Summaries",
            description: "Instantly transform lengthy lectures into bite-sized, actionable notes.",
            icon: "sparkles.square.filled.on.square"
        ),
        OnboardingStep(
            title: "Deep Work Timer",
            description: "Build unstoppable momentum with our immersive Pomodoro focus sessions.",
            icon: "timer.circle.fill"
        )
    ]
    
    public var body: some View {
        ZStack {
            // Animated Mesh-like Background
            Theme.Gradients.backgroundGradient.ignoresSafeArea()
            
            GeometryReader { proxy in
                Circle()
                    .fill(Theme.Colors.primaryAccent.opacity(0.3))
                    .frame(width: proxy.size.width * 1.5)
                    .blur(radius: 60)
                    .offset(x: -proxy.size.width * 0.5, y: isAnimating ? -100 : 100)
                    .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: isAnimating)
                
                Circle()
                    .fill(Theme.Colors.secondaryAccent.opacity(0.2))
                    .frame(width: proxy.size.width * 1.5)
                    .blur(radius: 80)
                    .offset(x: proxy.size.width * 0.5, y: isAnimating ? 100 : -100)
                    .animation(.easeInOut(duration: 5).repeatForever(autoreverses: true), value: isAnimating)
            }
            .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                // Paging View
                TabView(selection: $currentStep) {
                    ForEach(0..<steps.count, id: \.self) { index in
                        VStack(spacing: 40) {
                            // Icon with glowing effect
                            ZStack {
                                Circle()
                                    .fill(Theme.Colors.glassBackground)
                                    .frame(width: 140, height: 140)
                                    .overlay(
                                        Circle().strokeBorder(Theme.Colors.glassBorder, lineWidth: 1)
                                    )
                                
                                Image(systemName: steps[index].icon)
                                    .font(.system(size: 64, weight: .light))
                                    .foregroundStyle(Theme.Gradients.primaryGradient)
                                    .shadow(color: Theme.Colors.primaryAccent.opacity(0.5), radius: 20, x: 0, y: 10)
                            }
                            
                            VStack(spacing: 16) {
                                Text(steps[index].title)
                                    .font(Theme.Typography.title1)
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                                
                                Text(steps[index].description)
                                    .font(Theme.Typography.body)
                                    .foregroundColor(Theme.Colors.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 40)
                            }
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .frame(height: 450)
                
                // Custom Pagination Indicator
                HStack(spacing: 8) {
                    ForEach(0..<steps.count, id: \.self) { index in
                        Capsule()
                            .fill(currentStep == index ? Theme.Colors.primaryAccent : Theme.Colors.glassBorder)
                            .frame(width: currentStep == index ? 24 : 8, height: 8)
                            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: currentStep)
                    }
                }
                .padding(.vertical, 32)
                
                Spacer()
                
                // Action Button
                PrimaryButton(title: currentStep == steps.count - 1 ? "Get Started" : "Continue") {
                    HapticUtility.playSelection()
                    if currentStep < steps.count - 1 {
                        withAnimation {
                            currentStep += 1
                        }
                    } else {
                        HapticUtility.playImpact(style: .heavy)
                        environment.completeOnboarding()
                    }
                }
                .padding(.horizontal, Theme.Layout.largePadding)
                .padding(.bottom, 50)
            }
        }
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    OnboardingView(environment: AppEnvironment.shared)
}
