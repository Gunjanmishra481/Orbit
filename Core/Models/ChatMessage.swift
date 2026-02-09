import SwiftData
import Foundation

@Model
class ChatMessage {
    
    var text: String
    var isUser: Bool
    var timestamp: Date
    
    init(text: String, isUser: Bool) {
        self.text = text
        self.isUser = isUser
        self.timestamp = .now
    }
}

