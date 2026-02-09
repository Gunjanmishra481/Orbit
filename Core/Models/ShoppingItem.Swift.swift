import SwiftData
import Foundation

@Model
class ShoppingItem {
    
    var name: String
    var bought: Bool
    
    init(name: String) {
        self.name = name
        self.bought = false
    }
}

