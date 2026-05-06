import SwiftUI

/// An animated circular progress ring component
public struct ProgressRing: View {
    var progress: Double
    var color: Color = Theme.Colors.primaryAccent
    var lineWidth: CGFloat = 12.0
    
    public var body: some View {
        ZStack {
            // Background Ring
            Circle()
                .stroke(
                    color.opacity(0.2),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
            
            // Foreground Ring
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    color,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: 0.6, dampingFraction: 0.8), value: progress)
        }
    }
}

#Preview {
    ZStack {
        Theme.Gradients.backgroundGradient.ignoresSafeArea()
        ProgressRing(progress: 0.7)
            .frame(width: 150, height: 150)
    }
}
