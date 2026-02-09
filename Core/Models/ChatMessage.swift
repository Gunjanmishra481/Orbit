import Foundation
import SwiftData

@Model
class ChatMessage: Identifiable {
    
    var id: UUID
    var text: String
    var isUser: Bool
    var timestamp: Date
    
    // Optional buttons
    var options: [String]?
    
    init(
        text: String,
        isUser: Bool,
        options: [String]? = nil
    ) {
        self.id = UUID()
        self.text = text
        self.isUser = isUser
        self.timestamp = Date()
        self.options = options
    }
}

