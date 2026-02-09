import SwiftData
import Foundation

@Model
class Task {
    
    var title: String
    var date: Date
    var completed: Bool
    
    init(title: String, date: Date) {
        self.title = title
        self.date = date
        self.completed = false
    }
}

