import SwiftUI
import SwiftData

@MainActor
public final class PlannerViewModel: ObservableObject {
    @Published public var subjectName: String = ""
    @Published public var availableHours: Double = 2.0
    @Published public var deadline: Date = Date().addingTimeInterval(86400 * 3) // 3 days
    @Published public var generatedSchedule: [TaskItem] = []
    
    public init() {}
    
    public func generateSchedule(context: ModelContext) {
        guard !subjectName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        let totalSessions = Int(availableHours / 0.5) // 30 min sessions
        var newTasks: [TaskItem] = []
        
        for i in 0..<totalSessions {
            // Distribute the tasks across the days up to deadline
            let timeInterval = deadline.timeIntervalSinceNow / Double(totalSessions)
            let taskDate = Date().addingTimeInterval(timeInterval * Double(i + 1))
            
            let taskTitle = "\(subjectName) - Session \(i + 1)"
            let task = TaskItem(title: taskTitle, taskDescription: "Smart generated study session for \(subjectName)", isCompleted: false, dueDate: taskDate, priority: .medium)
            
            newTasks.append(task)
            context.insert(task)
        }
        
        self.generatedSchedule = newTasks.sorted(by: { $0.dueDate < $1.dueDate })
        self.subjectName = ""
        self.availableHours = 2.0
    }
}
