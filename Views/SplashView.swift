import SwiftUI

public struct SplashView: View {
    @State private var isAnimating = false
    @State private var logoOpacity = 0.0
    @State private var backgroundScale = 1.0
    
    // Binding to tell parent the splash is done
    @Binding var isActive: Bool
    
    public var body: some View {
        ZStack {
            // Animated background
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                // Subtle glowing orb
                Circle()
                    .fill(Theme.Gradients.primaryGradient)
                    .frame(width: 300, height: 300)
                    .blur(radius: 100)
                    .scaleEffect(backgroundScale)
                    .opacity(0.4)
            }
            
            // Logo
            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .font(.system(size: 80, weight: .thin))
                    .foregroundColor(.white)
                    .scaleEffect(isAnimating ? 1.0 : 0.5)
                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
                
                Text(Constants.Strings.appName)
                    .font(Theme.Typography.largeTitle)
                    .foregroundColor(.white)
                    .tracking(2)
                    .opacity(logoOpacity)
                    .offset(y: logoOpacity == 1 ? 0 : 20)
            }
        }
        .onAppear {
            // Trigger haptic on launch
            HapticUtility.playImpact(style: .medium)
            
            // Animation sequence
            withAnimation(.spring(response: 1.2, dampingFraction: 0.8)) {
                isAnimating = true
                backgroundScale = 1.2
            }
            
            withAnimation(.easeOut(duration: 0.8).delay(0.3)) {
                logoOpacity = 1.0
            }
            
            // Dismiss after 2.5 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                withAnimation(.easeInOut(duration: 0.5)) {
                    isActive = false
                }
            }
        }
    }
}

#Preview {
    SplashView(isActive: .constant(true))
}
