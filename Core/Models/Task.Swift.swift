import SwiftData
import Foundation

@Model
class Task {
    
    var title: String
    var dueDate: Date
    var completed: Bool
    
    init(
        title: String,
        dueDate: Date,
        completed: Bool = false
    ) {
        self.title = title
        self.dueDate = dueDate
        self.completed = completed
    }
}

