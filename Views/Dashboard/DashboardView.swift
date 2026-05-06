import SwiftUI
import SwiftData

public struct DashboardView: View {
    @StateObject private var viewModel = DashboardViewModel()
    @Query(sort: \TaskItem.dueDate) private var upcomingTasks: [TaskItem]
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: Theme.Layout.largePadding) {
                        headerSection
                        statsSection
                        quoteSection
                        tasksSection
                    }
                    .padding(.horizontal, Theme.Layout.padding)
                    .padding(.bottom, 100) // Space for TabBar
                }
            }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: ProfileView()) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
    
    // MARK: - Header
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(viewModel.greeting)
                .font(Theme.Typography.title3)
                .foregroundColor(Theme.Colors.textSecondary)
            
            Text("Ready to focus?")
                .font(Theme.Typography.largeTitle)
                .foregroundColor(.white)
        }
        .padding(.top, Theme.Layout.padding)
    }
    
    // MARK: - Stats (Streak & Score)
    private var statsSection: some View {
        HStack(spacing: Theme.Layout.padding) {
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "flame.fill")
                        .foregroundColor(Theme.Colors.warning)
                        .font(.title2)
                    
                    Text("\(viewModel.studyStreak) Days")
                        .font(Theme.Typography.title1)
                        .foregroundColor(.white)
                    
                    Text("Study Streak")
                        .font(Theme.Typography.caption)
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .foregroundColor(Theme.Colors.success)
                        .font(.title2)
                    
                    Text("\(viewModel.productivityScore)%")
                        .font(Theme.Typography.title1)
                        .foregroundColor(.white)
                    
                    Text("Productivity")
                        .font(Theme.Typography.caption)
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    // MARK: - Quote
    private var quoteSection: some View {
        GlassCard {
            HStack(spacing: 16) {
                Image(systemName: "quote.opening")
                    .font(.title)
                    .foregroundColor(Theme.Colors.primaryAccent)
                
                Text(viewModel.quoteOfTheDay)
                    .font(Theme.Typography.body)
                    .italic()
                    .foregroundColor(.white.opacity(0.9))
                
                Spacer()
            }
        }
    }
    
    // MARK: - Tasks
    private var tasksSection: some View {
        VStack(alignment: .leading, spacing: Theme.Layout.padding) {
            HStack {
                Text("Upcoming Tasks")
                    .font(Theme.Typography.title2)
                    .foregroundColor(.white)
                Spacer()
                Button("View All") {
                    // Action
                }
                .font(Theme.Typography.subheadline)
                .foregroundColor(Theme.Colors.primaryAccent)
            }
            
            if upcomingTasks.isEmpty {
                EmptyStateView(
                    icon: "sparkles",
                    title: "You're all caught up!",
                    message: "Enjoy your free time or jump into a new focus session."
                )
                .padding(.vertical, 8)
            } else {
                ForEach(upcomingTasks.prefix(3)) { task in
                    taskRow(task)
                }
            }
        }
    }
    
    private func taskRow(_ task: TaskItem) -> some View {
        GlassCard {
            HStack {
                Circle()
                    .stroke(Theme.Colors.primaryAccent, lineWidth: 2)
                    .frame(width: 24, height: 24)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.title)
                        .font(Theme.Typography.headline)
                        .foregroundColor(.white)
                        .strikethrough(task.isCompleted)
                    
                    Text(task.dueDate, style: .date)
                        .font(Theme.Typography.caption)
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                .padding(.leading, 8)
                
                Spacer()
                
                Circle()
                    .fill(priorityColor(task.priority))
                    .frame(width: 10, height: 10)
            }
        }
    }
    
    private func priorityColor(_ priority: TaskPriority) -> Color {
        switch priority {
        case .high: return Theme.Colors.error
        case .medium: return Theme.Colors.warning
        case .low: return Theme.Colors.success
        }
    }
}

#Preview {
    DashboardView()
        .modelContainer(MockData.shared.container)
}
