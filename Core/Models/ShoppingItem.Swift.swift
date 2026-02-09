import SwiftData

@Model
class ShoppingItem {
    
    var name: String
    var completed: Bool
    
    init(name: String, completed: Bool = false) {
        self.name = name
        self.completed = completed
    }
}


