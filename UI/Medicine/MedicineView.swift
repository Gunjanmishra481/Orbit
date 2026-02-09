import SwiftUI
import SwiftData

struct MedicineView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @Query
    private var meds: [Medicine]
    
    @State private var name = ""
    @State private var time = Date()
    
    var body: some View {
        
        ZStack {
            
            OrbitTheme.background
                .ignoresSafeArea()
            
            ScrollView {
                
                VStack(spacing: 20) {
                    
                    addCard
                    list
                }
                .padding()
            }
        }
        .navigationTitle("Medicine")
    }
}

extension MedicineView {
    
    var addCard: some View {
        
        GlassCard {
            
            VStack(spacing: 14) {
                
                TextField("Medicine name", text: $name)
                    .textFieldStyle(.roundedBorder)
                
                DatePicker(
                    "Time",
                    selection: $time,
                    displayedComponents: .hourAndMinute
                )
                
                Button("Add Reminder") {
                    
                    let med = Medicine(
                        name: name,
                        time: time
                    )
                    
                    context.insert(med)
                    
                    NotificationManager.shared
                        .scheduleMedicineReminder(
                            name: name,
                            time: time
                        )
                    
                    name = ""
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
    
    var list: some View {
        
        ForEach(meds) { med in
            
            GlassCard {
                
                HStack {
                    
                    VStack(alignment: .leading) {
                        
                        Text(med.name)
                            .font(.headline)
                        
                        Text(med.time, style: .time)
                            .foregroundStyle(.secondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName:
                            med.taken
                          ? "checkmark.circle.fill"
                          : "circle"
                    )
                    .font(.title2)
                    .onTapGesture {
                        med.taken.toggle()
                    }
                }
            }
        }
    }
}

