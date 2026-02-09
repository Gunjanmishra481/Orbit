import Foundation
import SwiftData

@Model
class Medicine {
    
    var name: String
    var dosage: String
    var time: Date
    var notes: String
    
    // For progress tracking
    var taken: Bool
    
    init(
        name: String,
        dosage: String,
        time: Date,
        notes: String = "",
        taken: Bool = false
    ) {
        self.name = name
        self.dosage = dosage
        self.time = time
        self.notes = notes
        self.taken = taken
    }
}

