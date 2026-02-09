import Foundation
import SwiftData
import SwiftUI

@MainActor
class ChatViewModel: ObservableObject {
    
    @Published var messages: [ChatMessage] = []
    
    private var context: ModelContext?
    
    // Inject later
    func setContext(_ context: ModelContext) {
        self.context = context
        loadMessages()
    }
    
    // Load messages
    func loadMessages() {
        
        guard let context else { return }
        
        let descriptor = FetchDescriptor<ChatMessage>(
            sortBy: [
                SortDescriptor(\.timestamp)
            ]
        )
        
        if let result = try? context.fetch(descriptor) {
            messages = result
        }
    }
    
    // Add message
    func addMessage(_ message: ChatMessage) {
        
        guard let context else { return }
        
        context.insert(message)
        try? context.save()
        
        loadMessages()
    }
    
    // Fetch tasks
    func fetchTasks() -> [Task] {
        
        guard let context else { return [] }
        
        let descriptor = FetchDescriptor<Task>()
        
        return (try? context.fetch(descriptor)) ?? []
    }
    
    // Fetch contacts
    func fetchContacts() -> [FavoriteContact] {
        
        guard let context else { return [] }
        
        let descriptor = FetchDescriptor<FavoriteContact>()
        
        return (try? context.fetch(descriptor)) ?? []
    }
}

