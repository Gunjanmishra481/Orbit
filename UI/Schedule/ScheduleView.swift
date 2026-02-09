import SwiftUI
import SwiftData

struct ScheduleView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @Query(sort: \Task.dueDate)
    private var tasks: [Task]
    
    @State private var showAdd = false
    @State private var title = ""
    @State private var date = Date()
    
    var body: some View {
        
        NavigationStack {
            
            List {
                
                ForEach(tasks) { task in
                    
                    HStack {
                        
                        Image(systemName: task.completed
                              ? "checkmark.circle.fill"
                              : "circle")
                        .foregroundColor(.blue)
                        .onTapGesture {
                            task.completed.toggle()
                        }
                        
                        VStack(alignment: .leading) {
                            
                            Text(task.title)
                                .strikethrough(task.completed)
                                .foregroundColor(task.completed ? .gray : .white)
                            
                            Text(task.dueDate, style: .date)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .onDelete(perform: deleteTask)
            }
            .listStyle(.insetGrouped)
            .background(Color.black)
            
            .navigationTitle("Schedule")
            
            .toolbar {
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                }
            }
            
            .sheet(isPresented: $showAdd) {
                addSheet
            }
        }
    }
    
    // MARK: - Add Task Sheet
    
    private var addSheet: some View {
        
        NavigationStack {
            
            Form {
                
                Section("Task") {
                    TextField("Doctor Appointment", text: $title)
                }
                
                Section("Date") {
                    DatePicker(
                        "Due Date",
                        selection: $date,
                        displayedComponents: .date
                    )
                }
                
                Button("Save") {
                    
                    let task = Task(
                        title: title,
                        dueDate: date
                    )
                    
                    context.insert(task)
                    
                    title = ""
                    date = Date()
                    showAdd = false
                }
                .disabled(title.isEmpty)
            }
            
            .navigationTitle("New Task")
            
            .toolbar {
                
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        showAdd = false
                    }
                }
            }
        }
    }
    
    // MARK: - Delete
    
    private func deleteTask(at offsets: IndexSet) {
        
        for index in offsets {
            context.delete(tasks[index])
        }
    }
}

