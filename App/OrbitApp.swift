import SwiftUI
import SwiftData

@main
struct OrbitApp: App {
    
    // Create ONE shared container
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(
                for:
                    Medicine.self,
                Task.self,
                ShoppingItem.self,
                ChatMessage.self,
                FavoriteContact.self
            )
        } catch {
            fatalError("Failed to create container: \(error)")
        }
    }
    
    var body: some Scene {
        
        WindowGroup {
            
            OrbitRootView()
                .environment(\.modelContext, container.mainContext)
                .onAppear {
                    seedContactsIfNeeded()
                }
        }
        .modelContainer(container)
    }
    
    // Seed demo contacts ONCE using SAME container
    func seedContactsIfNeeded() {
        
        let context = container.mainContext
        
        do {
            let existing = try context.fetch(
                FetchDescriptor<FavoriteContact>()
            )
            
            if !existing.isEmpty { return }
            
            let contacts = [
                
                FavoriteContact(
                    name: "Mom",
                    phone: "9876543210"
                ),
                
                FavoriteContact(
                    name: "Dad",
                    phone: "9123456780"
                ),
                
                FavoriteContact(
                    name: "Doctor",
                    phone: "9000011111"
                ),
                
                FavoriteContact(
                    name: "Best Friend",
                    phone: "9999988888"
                )
            ]
            
            contacts.forEach {
                context.insert($0)
            }
            
            try context.save()
            
            print("✅ Contacts seeded")
            
        } catch {
            
            print("❌ Seeding failed:", error)
        }
    }
}

