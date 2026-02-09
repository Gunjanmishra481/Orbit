import SwiftUI
import SwiftData

@main
struct OrbitApp: App {
    
    var body: some Scene {
        
        WindowGroup {
            
            OrbitRootView()
                .onAppear {
                    setupDefaultContacts()
                }
        }
        .modelContainer(for: [
            Medicine.self,
            Task.self,
            ShoppingItem.self,
            ChatMessage.self,
            FavoriteContact.self
        ])
    }
    
    // Default demo contacts
    func setupDefaultContacts() {
        
        do {
            
            let container = try ModelContainer(
                for: FavoriteContact.self
            )
            
            let context = container.mainContext
            
            let existing = try context.fetch(
                FetchDescriptor<FavoriteContact>()
            )
            
            if !existing.isEmpty { return }
            
            context.insert(
                FavoriteContact(
                    name: "Mom",
                    phone: "9876543210"
                )
            )
            
            context.insert(
                FavoriteContact(
                    name: "Dad",
                    phone: "9123456780"
                )
            )
            
            context.insert(
                FavoriteContact(
                    name: "Doctor",
                    phone: "9000011111"
                )
            )
            
        } catch {
            print("Contact setup failed")
        }
    }
}

