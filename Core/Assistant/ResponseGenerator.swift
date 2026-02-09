import Foundation

class ResponseGenerator {
    
    static func reply(
        for intent: UserIntent,
        context: ChatContext
    ) -> ChatResponse {
        
        switch intent {
            
        case .help:
            return .showContacts
            
        case .outing:
            if context.hasTasks {
                return .showSchedule
            } else {
                return .suggestPlans
            }
            
        case .sleep:
            return .simple(
                "Would you like me to set an alarm for 7 hours?"
            )
            
        case .medicine:
            return .simple(
                "You have medicine reminders today."
            )
            
        case .unknown:
            return .simple(
                "I’m here to help. Tell me more 😊"
            )
        }
    }
}

