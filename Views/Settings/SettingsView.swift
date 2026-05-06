import SwiftUI

public struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = true
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @AppStorage("dailyGoalHours") private var dailyGoalHours = 2.0
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                List {
                    Section(header: Text("Preferences").foregroundColor(Theme.Colors.textSecondary)) {
                        Toggle("Dark Mode", isOn: $isDarkMode)
                            .tint(Theme.Colors.primaryAccent)
                        
                        Toggle("Enable Notifications", isOn: $notificationsEnabled)
                            .tint(Theme.Colors.primaryAccent)
                    }
                    .listRowBackground(Theme.Colors.glassBackground)
                    .foregroundColor(.white)
                    
                    Section(header: Text("Goals").foregroundColor(Theme.Colors.textSecondary)) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Daily Study Goal: \(dailyGoalHours, specifier: "%.1f") hrs")
                                .foregroundColor(.white)
                            Slider(value: $dailyGoalHours, in: 0.5...10, step: 0.5)
                                .tint(Theme.Colors.primaryAccent)
                        }
                        .padding(.vertical, 4)
                    }
                    .listRowBackground(Theme.Colors.glassBackground)
                    
                    Section(header: Text("About").foregroundColor(Theme.Colors.textSecondary)) {
                        HStack {
                            Text("Version")
                            Spacer()
                            Text("1.0.0 (MVP)")
                                .foregroundColor(Theme.Colors.textSecondary)
                        }
                        HStack {
                            Text("Developer")
                            Spacer()
                            Text("NovaFlow Team")
                                .foregroundColor(Theme.Colors.textSecondary)
                        }
                    }
                    .listRowBackground(Theme.Colors.glassBackground)
                    .foregroundColor(.white)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SettingsView()
}
