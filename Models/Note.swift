import Foundation
import SwiftData

@Model
public final class Note {
    public var id: UUID
    public var title: String
    public var originalContent: String
    public var aiSummary: String?
    public var createdAt: Date
    
    public init(
        id: UUID = UUID(),
        title: String,
        originalContent: String,
        aiSummary: String? = nil,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.originalContent = originalContent
        self.aiSummary = aiSummary
        self.createdAt = createdAt
    }
}
