import SwiftUI
import SwiftData

struct ProgressScreen: View {
    
    @Query private var medicines: [Medicine]
    @Query private var shopping: [ShoppingItem]
    @Query private var tasks: [Task]
    
    var body: some View {
        
        ScrollView {
            
            VStack(spacing: 32) {
                
                Text("Your Progress")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                
                progressCard(
                    title: "Medicines",
                    done: medicines.filter { $0.taken }.count,
                    total: medicines.count
                )
                
                progressCard(
                    title: "Shopping",
                    done: shopping.filter { $0.completed }.count,
                    total: shopping.count
                )
                
                progressCard(
                    title: "Tasks",
                    done: tasks.filter { $0.completed }.count,
                    total: tasks.count
                )
                
                Spacer()
            }
            .padding()
        }
        .background(Color.black)
    }
    
    // MARK: - Card
    
    private func progressCard(
        title: String,
        done: Int,
        total: Int
    ) -> some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            Text(title)
                .font(.headline)
            
            SwiftUI.ProgressView(
                value: Double(done),
                total: Double(max(total, 1))
            )
            
            Text("\(done) of \(total) completed")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

