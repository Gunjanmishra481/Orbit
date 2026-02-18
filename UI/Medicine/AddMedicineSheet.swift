import SwiftUI
import SwiftData

struct AddMedicineSheet: View {

    @Environment(\.modelContext)
    private var context

    @Binding var isPresented: Bool
    @State private var name = ""
    @State private var dosage = ""
    @State private var time = Date()

    var body: some View {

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
                        isPresented = false
                    }
                }

                ToolbarItem(placement: .confirmationAction) {

                    Button("Save") {
                        save()
                    }
                    .disabled(name.isEmpty || dosage.isEmpty)
                }
            }
        }
    }

    private func save() {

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
        isPresented = false
    }
}
