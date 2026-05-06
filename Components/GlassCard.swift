import SwiftUI

/// A reusable glassmorphism card component
public struct GlassCard<Content: View>: View {
    let content: Content
    
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    public var body: some View {
        content
            .padding(Theme.Layout.padding)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius, style: .continuous)
                    .fill(Theme.Colors.glassBackground)
                    .background(
                        RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius, style: .continuous)
                            .fill(.ultraThinMaterial)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            gradient: Gradient(colors: [.white.opacity(0.3), .clear, .white.opacity(0.1)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ZStack {
        Theme.Gradients.backgroundGradient.ignoresSafeArea()
        
        GlassCard {
            VStack(alignment: .leading, spacing: 8) {
                Text("Study Session")
                    .font(Theme.Typography.headline)
                    .foregroundColor(Theme.Colors.textSecondary)
                
                Text("Mathematics")
                    .font(Theme.Typography.title1)
                    .foregroundColor(Theme.Colors.textPrimary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
    }
}
