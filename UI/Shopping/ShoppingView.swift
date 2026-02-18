import SwiftUI
import SwiftData

struct ShoppingView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @Query(sort: \ShoppingItem.name)
    private var items: [ShoppingItem]
    
    @State private var showAdd = false
    
    var body: some View {
        
        NavigationStack {
            
            List {
                
                ForEach(items) { item in
                    
                    HStack {
                        
                        Image(systemName: item.completed
                              ? "checkmark.circle.fill"
                              : "circle")
                        .foregroundColor(.blue)
                        .onTapGesture {
                            item.completed.toggle()
                        }
                        
                        Text(item.name)
                            .strikethrough(item.completed)
                            .foregroundColor(item.completed ? .gray : .white)
                    }
                }
                .onDelete(perform: deleteItem)
            }
            .listStyle(.insetGrouped)
            .background(Color.black)
            
            .navigationTitle("Shopping")
            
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
                AddShoppingItemSheet(isPresented: $showAdd)
            }
        }
    }

    // MARK: - Delete
    
    private func deleteItem(at offsets: IndexSet) {
        
        for index in offsets {
            context.delete(items[index])
        }
    }
}

