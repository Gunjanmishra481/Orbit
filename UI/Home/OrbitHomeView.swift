import SwiftUI

struct OrbitHomeView: View {
    
    @State private var showAddMedicine = false
    @State private var showAddTask = false
    
    var body: some View {
        
        ZStack {
            
            // Main Content
            ScrollView {
                
                VStack(spacing: 24) {
                    
                    header
                    quickActions
                    overview
                }
                .padding()
            }
            .background(OrbitTheme.background)
            
            // Floating Chat Button
            floatingChatButton
        }
        .navigationTitle("Orbit")
        .navigationBarTitleDisplayMode(.large)
        
        // Add Medicine Sheet
        .sheet(isPresented: $showAddMedicine) {
            NavigationStack {
                MedicineView()
            }
        }
        
        // Add Task Sheet
        .sheet(isPresented: $showAddTask) {
            NavigationStack {
                ScheduleView()
            }
        }
    }
}

// MARK: - Components
extension OrbitHomeView {
    
    var header: some View {
        
        VStack(alignment: .leading, spacing: 6) {
            
            Text("Welcome Back 👋")
                .font(.title2.bold())
            
            Text("Everything is on track today.")
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    var quickActions: some View {
        
        HStack(spacing: 16) {
            
            QuickButton(
                title: "Add Medicine",
                icon: "plus.circle.fill"
            ) {
                showAddMedicine = true
            }
            
            QuickButton(
                title: "Add Task",
                icon: "calendar.badge.plus"
            ) {
                showAddTask = true
            }
        }
    }
    
    var overview: some View {
        
        VStack(spacing: 16) {
            
            NavigationLink {
                MedicineView()
            } label: {
                OverviewRow(
                    icon: "pills.fill",
                    title: "Medicines",
                    subtitle: "View reminders"
                )
            }
            
            NavigationLink {
                ShoppingView()
            } label: {
                OverviewRow(
                    icon: "cart.fill",
                    title: "Shopping",
                    subtitle: "Your list"
                )
            }
            
            NavigationLink {
                ScheduleView()
            } label: {
                OverviewRow(
                    icon: "calendar",
                    title: "Schedule",
                    subtitle: "Upcoming tasks"
                )
            }
        }
    }
    
    // Floating Button
    var floatingChatButton: some View {
        
        NavigationLink {
            
            ChatView()
            
        } label: {
            
            Image(systemName: "message.fill")
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(Color.blue)
                .clipShape(Circle())
                .shadow(radius: 6)
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .bottomTrailing
        )
    }
}

