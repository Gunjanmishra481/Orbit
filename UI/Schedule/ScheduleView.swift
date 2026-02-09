import SwiftUI
import SwiftData

struct ScheduleView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @Query
    private var tasks: [Task]
    
    @State private var title = ""
    @State private var date = Date()
    
    var body: some View {
        
        ZStack {
            
            OrbitTheme.background
                .ignoresSafeArea()
            
            ScrollView {
                
                VStack(spacing: 20) {
                    
                    // Add Task Card
                    GlassCard {
                        
                        VStack(spacing: 14) {
                            
                            TextField("Task title", text: $title)
                            
                            DatePicker(
                                "Date",
                                selection: $date
                            )
                            
                            Button("Add Task") {
                                
                                guard !title.isEmpty else { return }
                                
                                let task = Task(
                                    title: title,
                                    date: date
                                )
                                
                                context.insert(task)
                                
                                title = ""
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                    
                    // Task List
                    VStack(spacing: 14) {
                        
                        ForEach(tasks) { task in
                            
                            GlassCard {
                                
                                HStack {
                                    
                                    VStack(alignment: .leading) {
                                        
                                        Text(task.title)
                                            .font(.headline)
                                        
                                        Text(task.date, style: .date)
                                            .foregroundStyle(.secondary)
                                    }
                                    
                                    Spacer()
                                    
                                    Image(systemName:
                                            task.completed
                                          ? "checkmark.circle.fill"
                                          : "circle"
                                    )
                                    .font(.title2)
                                    .onTapGesture {
                                        task.completed.toggle()
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Schedule")
    }
}

