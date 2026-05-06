import SwiftUI
import SwiftData

public struct PlannerView: View {
    @StateObject private var viewModel = PlannerViewModel()
    @Environment(\.modelContext) private var modelContext
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Layout.largePadding) {
                        header
                        inputForm
                        
                        if !viewModel.generatedSchedule.isEmpty {
                            scheduleSection
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle("Smart Planner")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Plan Your Study")
                .font(Theme.Typography.title1)
                .foregroundColor(.white)
            
            Text("Enter your subject and constraints, and AI will generate an optimal study schedule.")
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var inputForm: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 20) {
                // Subject Input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Subject / Topic")
                        .font(Theme.Typography.headline)
                        .foregroundColor(Theme.Colors.textSecondary)
                    
                    TextField("e.g. Advanced Calculus", text: $viewModel.subjectName)
                        .padding()
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(Theme.Layout.smallCornerRadius)
                        .foregroundColor(.white)
                }
                
                // Available Hours Slider
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Available Hours")
                            .font(Theme.Typography.headline)
                            .foregroundColor(Theme.Colors.textSecondary)
                        Spacer()
                        Text("\(viewModel.availableHours, specifier: "%.1f") hrs")
                            .font(Theme.Typography.headline)
                            .foregroundColor(.white)
                    }
                    
                    Slider(value: $viewModel.availableHours, in: 0.5...10, step: 0.5)
                        .tint(Theme.Colors.primaryAccent)
                }
                
                // Deadline Picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("Deadline")
                        .font(Theme.Typography.headline)
                        .foregroundColor(Theme.Colors.textSecondary)
                    
                    DatePicker("", selection: $viewModel.deadline, in: Date()..., displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .accentColor(Theme.Colors.primaryAccent)
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(Theme.Layout.smallCornerRadius)
                        // Note: Graphical date picker in dark mode works beautifully
                }
                
                PrimaryButton(title: "Generate Plan", icon: "calendar.badge.plus") {
                    withAnimation {
                        viewModel.generateSchedule(context: modelContext)
                    }
                }
                .disabled(viewModel.subjectName.isEmpty)
                .opacity(viewModel.subjectName.isEmpty ? 0.5 : 1.0)
            }
        }
    }
    
    private var scheduleSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Generated Schedule")
                .font(Theme.Typography.title2)
                .foregroundColor(.white)
            
            ForEach(viewModel.generatedSchedule) { task in
                GlassCard {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(task.title)
                                .font(Theme.Typography.headline)
                                .foregroundColor(.white)
                            Text(task.dueDate, style: .date)
                                .font(Theme.Typography.caption)
                                .foregroundColor(Theme.Colors.secondaryAccent)
                        }
                        Spacer()
                        Image(systemName: "clock.fill")
                            .foregroundColor(Theme.Colors.textSecondary)
                    }
                }
                .transition(.move(edge: .leading).combined(with: .opacity))
            }
        }
    }
}

#Preview {
    PlannerView()
        .modelContainer(MockData.shared.container)
}
