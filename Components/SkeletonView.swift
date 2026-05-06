import SwiftUI

/// A premium shimmering skeleton loader component
public struct SkeletonView: View {
    @State private var isAnimating = false
    var width: CGFloat?
    var height: CGFloat
    var cornerRadius: CGFloat = 8
    
    public init(width: CGFloat? = nil, height: CGFloat, cornerRadius: CGFloat = 8) {
        self.width = width
        self.height = height
        self.cornerRadius = cornerRadius
    }
    
    public var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(Theme.Colors.glassBackground)
            .frame(width: width, height: height)
            .overlay(
                // Shimmer effect
                GeometryReader { geometry in
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [.clear, .white.opacity(0.1), .clear]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * 2)
                        .offset(x: isAnimating ? geometry.size.width : -geometry.size.width * 2)
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .onAppear {
                withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                    isAnimating = true
                }
            }
    }
}

/// A block of text skeletons for mocking paragraphs
public struct SkeletonTextBlock: View {
    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SkeletonView(height: 24, cornerRadius: 12)
            SkeletonView(width: UIScreen.main.bounds.width * 0.7, height: 16)
            SkeletonView(width: UIScreen.main.bounds.width * 0.8, height: 16)
            SkeletonView(width: UIScreen.main.bounds.width * 0.5, height: 16)
        }
    }
}

#Preview {
    ZStack {
        Theme.Gradients.backgroundGradient.ignoresSafeArea()
        SkeletonTextBlock()
            .padding()
    }
}
