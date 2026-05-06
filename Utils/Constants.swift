import Foundation

/// Application-wide constants
public enum Constants {
    public enum API {
        public static let openAIBaseURL = "https://api.openai.com/v1"
        // Note: Real API keys should never be stored in source code. 
        // This is a placeholder for development.
        public static let mockAPIKey = "sk-mock-key-12345"
    }
    
    public enum Timer {
        public static let defaultFocusMinutes = 25
        public static let defaultShortBreakMinutes = 5
        public static let defaultLongBreakMinutes = 15
    }
    
    public enum UI {
        public static let defaultAnimationDuration = 0.3
        public static let glassBlurRadius: CGFloat = 10.0
    }
    
    public enum Strings {
        public static let appName = "NovaFlow"
        public static let dashboardGreeting = "Ready to focus?"
        public static let defaultQuote = "Focus on being productive instead of busy."
    }
}
