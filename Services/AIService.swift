import Foundation

public enum AIError: Error {
    case invalidResponse
    case networkError
    case timeout
}

/// Service responsible for handling AI interactions.
/// Currently mocked for MVP, but structured to easily swap with OpenAI or similar API.
public final class AIService {
    public static let shared = AIService()
    
    private init() {}
    
    /// Simulates generating a summary for a given text.
    public func generateSummary(for text: String) async throws -> String {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds
        
        if text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            throw AIError.invalidResponse
        }
        
        // Mock response
        return """
        ✨ **AI Summary:**
        
        • The main concept discussed is highly relevant to your recent studies.
        • Key formulas or dates have been extracted and highlighted.
        • Ensure you review the introductory paragraph as it holds the core thesis.
        
        **Action Item:** Review flashcards related to this topic before tomorrow's focus session.
        """
    }
}
