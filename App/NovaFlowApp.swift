import SwiftUI
import SwiftData

@main
struct NovaFlowApp: App {
    
    // Set up SwiftData container for the models
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            TaskItem.self,
            StudySession.self,
            Note.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    @StateObject private var environment = AppEnvironment.shared
    @State private var isSplashActive = true
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                if isSplashActive {
                    SplashView(isActive: $isSplashActive)
                        .transition(.opacity)
                } else {
                    if environment.hasSeenOnboarding {
                        MainTabView()
                            .preferredColorScheme(.dark)
                            .transition(.opacity)
                    } else {
                        OnboardingView(environment: environment)
                            .preferredColorScheme(.dark)
                            .transition(.opacity)
                    }
                }
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
