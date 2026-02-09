import SwiftUI

struct OrbitRootView: View {
    
    var body: some View {
        
        TabView {
            
            // Home
            NavigationStack {
                OrbitHomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            
            // Medicine
            NavigationStack {
                MedicineView()
            }
            .tabItem {
                Label("Medicine", systemImage: "pills.fill")
            }
            
            // Shopping
            NavigationStack {
                ShoppingView()
            }
            .tabItem {
                Label("Shopping", systemImage: "cart.fill")
            }
            
            // Schedule
            NavigationStack {
                ScheduleView()
            }
            .tabItem {
                Label("Schedule", systemImage: "calendar")
            }
            
            // Progress (Replaces More)
            NavigationStack {
                ProgressScreen()
            }
            .tabItem {
                Label("Progress", systemImage: "chart.bar.fill")
            }
        }
        .tint(.blue)
    }
}

