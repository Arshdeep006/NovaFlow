import SwiftUI

/// A reusable sleek primary button with gradient support
public struct PrimaryButton: View {
    var title: String
    var icon: String? = nil
    var action: () -> Void
    
    public var body: some View {
        Button(action: {
            // Haptic feedback on tap
            let impactMed = UIImpactFeedbackGenerator(style: .medium)
            impactMed.impactOccurred()
            action()
        }) {
            HStack(spacing: 8) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.headline)
                }
                Text(title)
                    .font(Theme.Typography.headline)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Theme.Gradients.primaryGradient)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.smallCornerRadius, style: .continuous))
            .shadow(color: Theme.Colors.primaryAccent.opacity(0.3), radius: 8, x: 0, y: 4)
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

/// Custom button style for a shrink effect on press
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

#Preview {
    ZStack {
        Theme.Gradients.backgroundGradient.ignoresSafeArea()
        PrimaryButton(title: "Start Session", icon: "play.fill") {
            print("Tapped")
        }
        .padding()
    }
}
