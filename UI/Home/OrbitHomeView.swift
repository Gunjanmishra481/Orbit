import SwiftUI
import SwiftData

struct OrbitHomeView: View {

    @Environment(\.colorblindMode) private var colorblindMode
    @State private var showAddMedicine = false
    @State private var showAddTask = false
    @State private var showAddShopping = false
    @State private var showChat = false
    @State private var isProgressExpanded = false

    @Query private var medicines: [Medicine]
    @Query private var tasks: [Task]
    @Query private var shopping: [ShoppingItem]

    private var totalItems: Int {
        medicines.count + tasks.count + shopping.count
    }

    private var totalCompleted: Int {
        medicines.filter { $0.taken }.count +
        tasks.filter { $0.completed }.count +
        shopping.filter { $0.completed }.count
    }

    private var progressPercent: Double {
        guard totalItems > 0 else { return 0 }
        return Double(totalCompleted) / Double(totalItems) * 100
    }

    var body: some View {

        ZStack {

            // Main Content
            ScrollView {

                VStack(alignment: .leading, spacing: 0) {

                    orbitTitle

                    header
                        .padding(.top, 12)

                    quickAddSection
                        .padding(.top, 24)

                    progressSection
                        .padding(.top, 32)
                }
                .padding()
            }
            .background(OrbitTheme.background)

            // Floating Chat Button
            floatingChatButton
        }
        .navigationBarTitleDisplayMode(.inline)

        // Add Medicine Sheet
        .sheet(isPresented: $showAddMedicine) {
            AddMedicineSheet(isPresented: $showAddMedicine)
        }

        // Add Task Sheet
        .sheet(isPresented: $showAddTask) {
            AddTaskSheet(isPresented: $showAddTask)
        }

        // Add Shopping Sheet
        .sheet(isPresented: $showAddShopping) {
            AddShoppingItemSheet(isPresented: $showAddShopping)
        }

        // Assistant Sheet
        .sheet(isPresented: $showChat) {
            NavigationStack {
                ChatView()
            }
        }
    }
}

// MARK: - Components
extension OrbitHomeView {

    var orbitTitle: some View {
        Text("Orbit")
            .font(.largeTitle)
            .fontWeight(.semibold)
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    var header: some View {

        VStack(alignment: .leading, spacing: 6) {

            Text("Welcome Back")
                .font(.title2)
                .fontWeight(.medium)

            Text(welcomeSubtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var welcomeSubtitle: String {
        if progressPercent >= 100 {
            return "Everything looks good today."
        } else if progressPercent > 60 {
            return "You're on track today."
        } else {
            return "Some items are pending."
        }
    }
    
    var quickAddSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Quick Add")
                .font(.headline)
                .foregroundStyle(.secondary)

            HStack(spacing: 16) {

                quickAddItem(icon: "pills.fill", title: "Medicine") {
                    showAddMedicine = true
                }

                quickAddItem(icon: "calendar", title: "Task") {
                    showAddTask = true
                }

                quickAddItem(icon: "cart.fill", title: "Shopping") {
                    showAddShopping = true
                }
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func quickAddItem(icon: String, title: String, action: @escaping () -> Void) -> some View {

        Button(action: action) {

            VStack(spacing: 8) {

                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.primary)

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.primary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(12)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .black.opacity(0.06), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
        .aspectRatio(1, contentMode: .fit)
        .frame(maxWidth: .infinity)
    }

    var progressSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Button {

                withAnimation(.easeInOut(duration: 0.25)) {
                    isProgressExpanded.toggle()
                }
            } label: {

                HStack {

                    Text("Today's Progress")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Spacer()

                    Image(systemName: isProgressExpanded ? "chevron.up" : "chevron.down")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                }
            }
            .buttonStyle(.plain)

            if totalItems == 0 {

                Text("Nothing planned yet — you're all set!")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {

                overallProgressView

                if isProgressExpanded {

                    HStack(spacing: 12) {

                        miniProgressItem(
                            icon: "pills.fill",
                            title: "Medicines",
                            done: medicines.filter { $0.taken }.count,
                            total: medicines.count
                        )

                        miniProgressItem(
                            icon: "calendar",
                            title: "Tasks",
                            done: tasks.filter { $0.completed }.count,
                            total: tasks.count
                        )

                        miniProgressItem(
                            icon: "cart.fill",
                            title: "Shopping",
                            done: shopping.filter { $0.completed }.count,
                            total: shopping.count
                        )
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isProgressExpanded)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: OrbitTheme.radius, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
    }

    private var overallProgressView: some View {
        VStack(alignment: .leading, spacing: 6) {
            ProgressView(
                value: Double(totalCompleted),
                total: Double(max(totalItems, 1))
            )
            .tint(colorblindMode ? Color.primary : Color.blue)
            .scaleEffect(y: colorblindMode ? 1.2 : 1.0, anchor: .center)
            Text("\(totalCompleted) of \(totalItems) completed")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private func miniProgressItem(icon: String, title: String, done: Int, total: Int) -> some View {

        VStack(spacing: 6) {

            Image(systemName: icon)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(title)
                .font(.caption2)
                .foregroundStyle(.secondary)

            if total == 0 {

                Text("—")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            } else {

                ProgressView(value: Double(done), total: Double(max(total, 1)))
                    .tint(colorblindMode ? Color.primary : Color.blue)
                    .scaleEffect(y: colorblindMode ? 0.75 : 0.6, anchor: .center)

                Text("\(done)/\(total)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    // Floating Button
    var floatingChatButton: some View {

        Button {
            showChat = true
        } label: {
            Image(systemName: "message.fill")
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(Color.blue)
                .clipShape(Circle())
                .shadow(radius: 6)
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .bottomTrailing
        )
    }
}

