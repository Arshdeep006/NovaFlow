import SwiftUI

/// Manages global application state
@MainActor
public final class AppEnvironment: ObservableObject {
    @AppStorage("hasSeenOnboarding") public var hasSeenOnboarding: Bool = false
    
    public static let shared = AppEnvironment()
    
    private init() {}
    
    public func completeOnboarding() {
        withAnimation {
            hasSeenOnboarding = true
        }
    }
}
