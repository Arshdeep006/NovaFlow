import SwiftUI

/// A modern, elegant empty state view inspired by Apple apps
public struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    
    public init(icon: String, title: String, message: String) {
        self.icon = icon
        self.title = title
        self.message = message
    }
    
    public var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 48, weight: .light))
                .foregroundColor(Theme.Colors.primaryAccent.opacity(0.6))
                .padding(.bottom, 8)
            
            Text(title)
                .font(Theme.Typography.title2)
                .foregroundColor(.white)
            
            Text(message)
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.glassBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .strokeBorder(Theme.Colors.glassBorder, lineWidth: 1)
                .blendMode(.overlay)
        )
    }
}

#Preview {
    ZStack {
        Theme.Gradients.backgroundGradient.ignoresSafeArea()
        EmptyStateView(
            icon: "checkmark.seal",
            title: "All Caught Up",
            message: "You have no upcoming tasks. Enjoy your day or add something new!"
        )
        .padding()
    }
}
