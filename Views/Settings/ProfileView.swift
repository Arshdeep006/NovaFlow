import SwiftUI

public struct ProfileView: View {
    @State private var showingSettings = false
    
    public var body: some View {
        NavigationStack {
            ZStack {
                Theme.Gradients.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Avatar
                        ZStack {
                            Circle()
                                .fill(Theme.Gradients.primaryGradient)
                                .frame(width: 120, height: 120)
                                .shadow(color: Theme.Colors.primaryAccent.opacity(0.4), radius: 10, x: 0, y: 5)
                            
                            Image(systemName: "person.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white)
                        }
                        .padding(.top, 40)
                        
                        // User Info
                        VStack(spacing: 8) {
                            Text("Alex Student")
                                .font(Theme.Typography.title1)
                                .foregroundColor(.white)
                            
                            Text("alex.student@university.edu")
                                .font(Theme.Typography.subheadline)
                                .foregroundColor(Theme.Colors.textSecondary)
                        }
                        
                        // Badges/Stats
                        HStack(spacing: 20) {
                            statBadge(value: "12", label: "Day Streak", icon: "flame.fill", color: Theme.Colors.warning)
                            statBadge(value: "45h", label: "Focused", icon: "clock.fill", color: Theme.Colors.primaryAccent)
                            statBadge(value: "Level 4", label: "Scholar", icon: "star.fill", color: Theme.Colors.success)
                        }
                        .padding(.top, 16)
                        
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingSettings = true }) {
                        Image(systemName: "gearshape.fill")
                            .foregroundColor(.white)
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
                    .presentationDetents([.medium, .large])
            }
        }
    }
    
    private func statBadge(value: String, label: String, icon: String, color: Color) -> some View {
        GlassCard {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                
                Text(value)
                    .font(Theme.Typography.headline)
                    .foregroundColor(.white)
                
                Text(label)
                    .font(Theme.Typography.caption)
                    .foregroundColor(Theme.Colors.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    ProfileView()
}
