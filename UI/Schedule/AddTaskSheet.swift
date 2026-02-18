import SwiftUI
import SwiftData

struct AddTaskSheet: View {

    @Environment(\.modelContext)
    private var context

    @Binding var isPresented: Bool
    @State private var title = ""
    @State private var date = Date()

    var body: some View {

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

                Section {

                    Button("Save") {

                        let task = Task(
                            title: title,
                            dueDate: date
                        )

                        context.insert(task)

                        title = ""
                        date = Date()
                        isPresented = false
                    }
                    .disabled(title.isEmpty)
                }
            }
            .navigationTitle("New Task")
            .toolbar {

                ToolbarItem(placement: .cancellationAction) {

                    Button("Cancel") {
                        isPresented = false
                    }
                }
            }
        }
    }
}
