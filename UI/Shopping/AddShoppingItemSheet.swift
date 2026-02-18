import SwiftUI
import SwiftData

struct AddShoppingItemSheet: View {

    @Environment(\.modelContext)
    private var context

    @Binding var isPresented: Bool
    @State private var newItem = ""

    var body: some View {

        NavigationStack {

            Form {

                Section("Item") {

                    TextField("Milk, Bread, Rice...", text: $newItem)
                }

                Section {

                    Button("Save") {

                        let item = ShoppingItem(name: newItem)
                        context.insert(item)

                        newItem = ""
                        isPresented = false
                    }
                    .disabled(newItem.isEmpty)
                }
            }
            .navigationTitle("New Item")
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
