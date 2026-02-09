import SwiftUI
import SwiftData

struct MedicineView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @Query(sort: \Medicine.time)
    private var medicines: [Medicine]
    
    @State private var showAdd = false
    
    @State private var name = ""
    @State private var dosage = ""
    @State private var time = Date()
    
    var body: some View {
        
        NavigationStack {
            
            List {
                
                if medicines.isEmpty {
                    
                    Text("No medicines added yet")
                        .foregroundColor(.gray)
                }
                
                ForEach(medicines) { med in
                    
                    HStack {
                        
                        Button {
                            
                            med.taken.toggle()
                            try? context.save()
                            
                        } label: {
                            
                            Image(systemName: med.taken
                                  ? "checkmark.circle.fill"
                                  : "circle")
                            .foregroundColor(.blue)
                        }
                        
                        VStack(alignment: .leading) {
                            
                            Text(med.name)
                                .font(.headline)
                                .strikethrough(med.taken)
                            
                            Text(med.dosage)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            Text(med.time.formatted(date: .omitted,
                                                    time: .shortened))
                            .font(.caption)
                            .foregroundColor(.gray)
                        }
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Medicines")
            .toolbar {
                
                ToolbarItem(placement: .topBarTrailing) {
                    
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                addSheet
            }
        }
    }
    
    // MARK: - Add Sheet
    
    var addSheet: some View {
        
        NavigationStack {
            
            Form {
                
                TextField("Medicine name", text: $name)
                
                TextField("Dosage", text: $dosage)
                
                DatePicker("Time",
                           selection: $time,
                           displayedComponents: .hourAndMinute)
            }
            .navigationTitle("Add Medicine")
            .toolbar {
                
                ToolbarItem(placement: .cancellationAction) {
                    
                    Button("Cancel") {
                        showAdd = false
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    
                    Button("Save") {
                        addMedicine()
                    }
                    .disabled(name.isEmpty || dosage.isEmpty)
                }
            }
        }
    }
    
    // MARK: - Add
    
    func addMedicine() {
        
        let med = Medicine(
            name: name,
            dosage: dosage,
            time: time,
            taken: false
        )
        
        context.insert(med)
        try? context.save()
        
        name = ""
        dosage = ""
        time = Date()
        
        showAdd = false
    }
    
    // MARK: - Delete
    
    func delete(at offsets: IndexSet) {
        
        for index in offsets {
            context.delete(medicines[index])
        }
        
        try? context.save()
    }
}

