import SwiftData
import Foundation

@Model
class Medicine {
    
    var name: String
    var time: Date
    var taken: Bool
    
    init(name: String, time: Date) {
        self.name = name
        self.time = time
        self.taken = false
    }
}

