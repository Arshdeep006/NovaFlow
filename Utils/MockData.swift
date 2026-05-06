import Foundation
import SwiftData

/// Provides highly realistic mock data for SwiftUI Previews and initial MVP testing
@MainActor
public class MockData {
    public static let shared = MockData()
    
    public let container: ModelContainer
    
    private init() {
        let schema = Schema([
            TaskItem.self,
            StudySession.self,
            Note.self
        ])
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        do {
            container = try ModelContainer(for: schema, configurations: [config])
            insertMockData(into: container.mainContext)
        } catch {
            fatalError("Failed to create mock container: \(error)")
        }
    }
    
    private func insertMockData(into context: ModelContext) {
        let tasks = [
            TaskItem(title: "Complete CS50 Assignment", taskDescription: "Finish the final project presentation", isCompleted: false, dueDate: Date().addingTimeInterval(3600*2), priority: .high),
            TaskItem(title: "Review Linear Algebra", taskDescription: "Matrix transformations and Eigenvectors", isCompleted: false, dueDate: Date().addingTimeInterval(86400), priority: .medium),
            TaskItem(title: "Design iOS Prototype", taskDescription: "Build Figma screens for onboarding", isCompleted: false, dueDate: Date().addingTimeInterval(86400 * 2), priority: .high),
            TaskItem(title: "Read Apple HIG", taskDescription: "Focus on navigation and haptics", isCompleted: true, dueDate: Date().addingTimeInterval(-86400), priority: .low)
        ]
        
        for task in tasks {
            context.insert(task)
        }
    }
}
