import SwiftUI
import Charts
import SwiftData

struct WeeklyData: Identifiable {
    let id = UUID()
    let day: String
    let hours: Double
}

public struct AnalyticsView: View {
    // Mock data for MVP
    let weeklyData: [WeeklyData] = [
        WeeklyData(day: "Mon", hours: 2.5),
        WeeklyData(day: "Tue", hours: 3.0),
        WeeklyData(day: "Wed", hours: 1.5),
        WeeklyData(day: "Thu", hours: 4.0),
        WeeklyData(day: "Fri", hours: 2.0),
        WeeklyData(day: "Sat", hours: 5.5),
        WeeklyData(day: "Sun", hours: 4.5)
    ]
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Layout.largePadding) {
                        overviewCards
                        chartSection
                        consistencySection
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle("Analytics")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var overviewCards: some View {
        HStack(spacing: Theme.Layout.padding) {
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Focus")
                        .font(Theme.Typography.caption)
                        .foregroundColor(Theme.Colors.textSecondary)
                    Text("23h")
                        .font(Theme.Typography.title1)
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Completion")
                        .font(Theme.Typography.caption)
                        .foregroundColor(Theme.Colors.textSecondary)
                    Text("84%")
                        .font(Theme.Typography.title1)
                        .foregroundColor(Theme.Colors.success)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    private var chartSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 16) {
                Text("Weekly Focus Trends")
                    .font(Theme.Typography.title2)
                    .foregroundColor(.white)
                
                Chart(weeklyData) { data in
                    BarMark(
                        x: .value("Day", data.day),
                        y: .value("Hours", data.hours)
                    )
                    .foregroundStyle(Theme.Gradients.primaryGradient)
                    .cornerRadius(6)
                }
                .frame(height: 200)
                .chartXAxis {
                    AxisMarks { value in
                        AxisValueLabel()
                            .foregroundStyle(Color.white.opacity(0.7))
                    }
                }
                .chartYAxis {
                    AxisMarks { value in
                        AxisGridLine().foregroundStyle(Color.white.opacity(0.1))
                        AxisValueLabel()
                            .foregroundStyle(Color.white.opacity(0.7))
                    }
                }
            }
        }
    }
    
    private var consistencySection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 16) {
                Text("Study Consistency")
                    .font(Theme.Typography.title2)
                    .foregroundColor(.white)
                
                HStack(spacing: 8) {
                    ForEach(0..<7) { index in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(index < 5 ? Theme.Colors.success : Theme.Colors.glassBackground)
                            .frame(height: 30)
                    }
                }
                
                Text("You've studied 5 out of the last 7 days. Keep it up!")
                    .font(Theme.Typography.subheadline)
                    .foregroundColor(Theme.Colors.textSecondary)
            }
        }
    }
}

#Preview {
    AnalyticsView()
}
