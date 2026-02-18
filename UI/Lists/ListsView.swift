import SwiftUI
import SwiftData

struct ListsView: View {

    @Environment(\.modelContext)
    private var context

    @Query(sort: \Medicine.time)
    private var medicines: [Medicine]

    @Query(sort: \Task.dueDate)
    private var tasks: [Task]

    @Query(sort: \ShoppingItem.name)
    private var shopping: [ShoppingItem]

    @AppStorage("colorblindMode") private var colorblindMode = false
    @State private var showAddMedicine = false
    @State private var showAddTask = false
    @State private var showAddShopping = false

    var body: some View {

        NavigationStack {

            List {

                Section("Medicines") {
                    ForEach(medicines) { med in
                        HStack(spacing: 12) {
                            Button {
                                med.taken.toggle()
                                try? context.save()
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: med.taken ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(colorblindMode ? Color.primary : Color.blue)
                                    if colorblindMode && med.taken {
                                        Text("Taken")
                                            .font(.caption2)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text(med.name)
                                    .strikethrough(med.taken)
                                Text(med.time.formatted(date: .omitted, time: .shortened))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                        }
                    }
                    .onDelete(perform: deleteMedicines)
                }

                Section("Tasks") {
                    ForEach(tasks) { task in
                        HStack(spacing: 12) {
                            Button {
                                task.completed.toggle()
                                try? context.save()
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(colorblindMode ? Color.primary : Color.blue)
                                    if colorblindMode && task.completed {
                                        Text("Completed")
                                            .font(.caption2)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text(task.title)
                                    .strikethrough(task.completed)
                                Text(task.dueDate.formatted(date: .abbreviated, time: .omitted))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                        }
                    }
                    .onDelete(perform: deleteTasks)
                }

                Section("Shopping") {
                    ForEach(shopping) { item in
                        HStack(spacing: 12) {
                            Button {
                                item.completed.toggle()
                                try? context.save()
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: item.completed ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(colorblindMode ? Color.primary : Color.blue)
                                    if colorblindMode && item.completed {
                                        Text("Completed")
                                            .font(.caption2)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            Text(item.name)
                                .strikethrough(item.completed)
                            Spacer()
                        }
                    }
                    .onDelete(perform: deleteShopping)
                }
            }
            .navigationTitle("Lists")
            .background(OrbitTheme.background)
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {
                    Menu {

                        Button {
                            showAddMedicine = true
                        } label: {
                            Label("Add Medicine", systemImage: "pills.fill")
                        }

                        Button {
                            showAddTask = true
                        } label: {
                            Label("Add Task", systemImage: "calendar.badge.plus")
                        }

                        Button {
                            showAddShopping = true
                        } label: {
                            Label("Add Shopping Item", systemImage: "cart.badge.plus")
                        }
                    } label: {
                        Image(systemName: "plus")
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Menu {

                        Toggle("Colorblind Mode", isOn: $colorblindMode)
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .sheet(isPresented: $showAddMedicine) {
                AddMedicineSheet(isPresented: $showAddMedicine)
            }
            .sheet(isPresented: $showAddTask) {
                AddTaskSheet(isPresented: $showAddTask)
            }
            .sheet(isPresented: $showAddShopping) {
                AddShoppingItemSheet(isPresented: $showAddShopping)
            }
        }
    }

    // MARK: - Delete

    private func deleteMedicines(at offsets: IndexSet) {
        for index in offsets {
            context.delete(medicines[index])
        }
        try? context.save()
    }

    private func deleteTasks(at offsets: IndexSet) {
        for index in offsets {
            context.delete(tasks[index])
        }
        try? context.save()
    }

    private func deleteShopping(at offsets: IndexSet) {
        for index in offsets {
            context.delete(shopping[index])
        }
        try? context.save()
    }
}
