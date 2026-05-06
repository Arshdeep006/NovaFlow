import SwiftUI

/// NovaFlow Theme System
/// Premium, futuristic, minimal, Apple-inspired aesthetics.
public enum Theme {
    
    // MARK: - Colors
    public enum Colors {
        // Deep OLED optimized dark mode backgrounds
        public static let background = Color(hex: "000000")
        public static let secondaryBackground = Color(hex: "111112")
        public static let tertiaryBackground = Color(hex: "1C1C1E")
        
        // Brand/Accent Colors (Glowing, Neon-inspired but calm)
        public static let primaryAccent = Color(hex: "6A5ACD") // Soft Slate Blue
        public static let secondaryAccent = Color(hex: "B088F9") // Soft Lavender
        public static let success = Color(hex: "30D158") // Apple Green
        public static let warning = Color(hex: "FF9F0A") // Apple Orange
        public static let error = Color(hex: "FF453A") // Apple Red
        
        // Text
        public static let textPrimary = Color.white
        public static let textSecondary = Color(hex: "8E8E93")
        
        // Glassmorphism base
        public static let glassBackground = Color.white.opacity(0.05)
        public static let glassBorder = Color.white.opacity(0.1)
    }
    
    // MARK: - Gradients
    public enum Gradients {
        // Soft mesh-like linear gradients
        public static let primaryGradient = LinearGradient(
            gradient: Gradient(colors: [Colors.primaryAccent, Colors.secondaryAccent]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        
        public static let successGradient = LinearGradient(
            gradient: Gradient(colors: [Colors.success.opacity(0.8), Colors.success]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        
        // Very subtle background gradient, almost pure black with a hint of purple tint at the top
        public static let backgroundGradient = LinearGradient(
            gradient: Gradient(colors: [Color(hex: "0D0A14"), Colors.background]),
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    // MARK: - Typography (Fonts)
    // Using Apple's San Francisco with specific tracking and rounded variants for a modern feel
    public enum Typography {
        public static let largeTitle = Font.system(.largeTitle, design: .rounded).weight(.bold)
        public static let title1 = Font.system(.title, design: .rounded).weight(.bold)
        public static let title2 = Font.system(.title2, design: .rounded).weight(.semibold)
        public static let title3 = Font.system(.title3, design: .rounded).weight(.medium)
        public static let headline = Font.system(.headline, design: .rounded).weight(.semibold)
        public static let body = Font.system(.body, design: .rounded).weight(.regular)
        public static let callout = Font.system(.callout, design: .rounded).weight(.regular)
        public static let subheadline = Font.system(.subheadline, design: .rounded).weight(.medium)
        public static let footnote = Font.system(.footnote, design: .rounded).weight(.medium)
        public static let caption = Font.system(.caption, design: .rounded).weight(.medium)
    }
    
    // MARK: - Layout & Styling
    public enum Layout {
        public static let cornerRadius: CGFloat = 24.0
        public static let smallCornerRadius: CGFloat = 16.0
        public static let padding: CGFloat = 20.0
        public static let largePadding: CGFloat = 32.0
    }
}

// MARK: - Color Extension for Hex
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
