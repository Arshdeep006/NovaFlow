import SwiftUI
import SwiftData
import Combine

@MainActor
public final class DashboardViewModel: ObservableObject {
    @Published public var productivityScore: Int = 85
    @汇Published public var studyStreak: Int = 12
    @Published public var quoteOfTheDay: String = Constants.Strings.defaultQuote
    @Published public var greeting: String = ""
    
    public init() {
        updateGreeting()
        fetchDailyQuote()
    }
    
    private func updateGreeting() {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12:
            greeting = "Good Morning,"
        case 12..<17:
            greeting = "Good Afternoon,"
        default:
            greeting = "Good Evening,"
        }
    }
    
    private func fetchDailyQuote() {
        // In a real app, this would fetch from an API
        // For MVP, we mock it
        let quotes = [
            "Focus on being productive instead of busy.",
            "The secret of getting ahead is getting started.",
            "Don't stop until you're proud.",
            "Small steps every day."
        ]
        quoteOfTheDay = quotes.randomElement() ?? Constants.Strings.defaultQuote
    }
}
