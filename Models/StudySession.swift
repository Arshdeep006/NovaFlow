import Foundation
import SwiftData

@Model
public final class StudySession {
    public var id: UUID
    public var subject: String
    public var durationMinutes: Int
    public var date: Date
    public var isCompleted: Bool
    
    public init(
        id: UUID = UUID(),
        subject: String,
        durationMinutes: Int,
        date: Date = Date(),
        isCompleted: Bool = false
    ) {
        self.id = id
        self.subject = subject
        self.durationMinutes = durationMinutes
        self.date = date
        self.isCompleted = isCompleted
    }
}
