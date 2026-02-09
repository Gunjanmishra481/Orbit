import Foundation

class IntentDetector {
    
    static func detect(from text: String) -> UserIntent {
        
        let lower = text.lowercased()
        
        if lower.contains("help") {
            return .help
        }
        
        if lower.contains("sleep")
            || lower.contains("tired")
            || lower.contains("sleepy") {
            return .sleep
        }
        
        if lower.contains("go out")
            || lower.contains("outing")
            || lower.contains("visit") {
            return .outing
        }
        
        if lower.contains("medicine")
            || lower.contains("pill") {
            return .medicine
        }
        
        return .unknown
    }
}

