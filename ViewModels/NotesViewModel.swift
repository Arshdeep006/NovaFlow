import SwiftUI
import SwiftData

@MainActor
public final class NotesViewModel: ObservableObject {
    @Published public var inputText: String = ""
    @Published public var generatedSummary: String? = nil
    @Published public var isGenerating: Bool = false
    @Published public var errorMessage: String? = nil
    
    public init() {}
    
    public func summarizeNote(context: ModelContext) async {
        guard !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        isGenerating = true
        errorMessage = nil
        generatedSummary = nil
        
        do {
            let summary = try await AIService.shared.generateSummary(for: inputText)
            self.generatedSummary = summary
            
            // Auto-save the note
            let newNote = Note(title: "Note from \(Date().formatted(.dateTime.month().day()))", originalContent: inputText, aiSummary: summary)
            context.insert(newNote)
            
        } catch {
            self.errorMessage = "Failed to generate summary. Please try again."
        }
        
        isGenerating = false
    }
    
    public func clear() {
        inputText = ""
        generatedSummary = nil
        errorMessage = nil
    }
}
