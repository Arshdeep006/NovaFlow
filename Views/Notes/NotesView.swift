import SwiftUI
import SwiftData

public struct NotesView: View {
    @StateObject private var viewModel = NotesViewModel()
    @Environment(\.modelContext) private var modelContext
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Layout.largePadding) {
                        header
                        inputSection
                        
                        if viewModel.isGenerating {
                            loadingSection
                        } else if let summary = viewModel.generatedSummary {
                            summarySection(summary: summary)
                        } else if let error = viewModel.errorMessage {
                            errorSection(error: error)
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle("AI Notes")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.Colors.glassBackground, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Summarize & Learn")
                .font(Theme.Typography.title1)
                .foregroundColor(.white)
            
            Text("Paste your study material below and let AI extract the key points and generate a summary.")
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var inputSection: some View {
        VStack(alignment: .trailing, spacing: 12) {
            TextEditor(text: $viewModel.inputText)
                .frame(minHeight: 150)
                .padding(8)
                .scrollContentBackground(.hidden)
                .background(Theme.Colors.glassBackground)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.smallCornerRadius))
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.Layout.smallCornerRadius)
                        .strokeBorder(Color.white.opacity(0.1), lineWidth: 1)
                )
                .foregroundColor(.white)
            
            PrimaryButton(title: "Generate Summary", icon: "sparkles") {
                Task {
                    await viewModel.summarizeNote(context: modelContext)
                }
            }
            .disabled(viewModel.inputText.isEmpty || viewModel.isGenerating)
            .opacity(viewModel.inputText.isEmpty ? 0.5 : 1.0)
        }
    }
    
    private var loadingSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Image(systemName: "sparkles")
                        .foregroundColor(Theme.Colors.primaryAccent)
                    Text("Generating Summary...")
                        .font(Theme.Typography.title2)
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                
                SkeletonTextBlock()
                    .padding(.top, 8)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .transition(.opacity.combined(with: .scale))
    }
    
    private func summarySection(summary: String) -> some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Image(systemName: "text.book.closed.fill")
                        .foregroundColor(Theme.Colors.secondaryAccent)
                    Text("AI Summary")
                        .font(Theme.Typography.title2)
                        .foregroundColor(.white)
                    Spacer()
                    Button(action: {
                        UIPasteboard.general.string = summary
                        let impact = UINotificationFeedbackGenerator()
                        impact.notificationOccurred(.success)
                    }) {
                        Image(systemName: "doc.on.doc")
                            .foregroundColor(Theme.Colors.primaryAccent)
                    }
                }
                
                Text(summary)
                    .font(Theme.Typography.body)
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.leading)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }
    
    private func errorSection(error: String) -> some View {
        GlassCard {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(Theme.Colors.error)
                Text(error)
                    .foregroundColor(Theme.Colors.error)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    NotesView()
        .modelContainer(MockData.shared.container)
}
