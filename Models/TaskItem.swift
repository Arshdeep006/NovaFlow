import Foundation
import SwiftData

@Model
public final class TaskItem {
    public var id: UUID
    public var title: String
    public var taskDescription: String
    public var isCompleted: Bool
    public var dueDate: Date
    public var priority: TaskPriority
    public var createdAt: Date
    
    public init(
        id: UUID = UUID(),
        title: String,
        taskDescription: String = "",
        isCompleted: Bool = false,
        dueDate: Date = Date().addingTimeInterval(86400),
        priority: TaskPriority = .medium,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.taskDescription = taskDescription
        self.isCompleted = isCompleted
        self.dueDate = dueDate
        self.priority = priority
        self.createdAt = createdAt
    }
}

public enum TaskPriority: Int, Codable, CaseIterable {
    case low = 0
    case medium = 1
    case high = 2
    
    public var title: String {
        switch self {
        case .low: return "Low"
        case .medium: return "Medium"
        case .high: return "High"
        }
    }
}
