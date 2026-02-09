import SwiftUI
import SwiftData

struct ShoppingView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @Query
    private var items: [ShoppingItem]
    
    @State private var text = ""
    
    var body: some View {
        
        ZStack {
            
            OrbitTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                // Add Item Card
                GlassCard {
                    
                    HStack {
                        
                        TextField("Add item", text: $text)
                        
                        Button("Add") {
                            
                            guard !text.isEmpty else { return }
                            
                            let item = ShoppingItem(name: text)
                            
                            context.insert(item)
                            
                            text = ""
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
                
                // Items List
                ScrollView {
                    
                    VStack(spacing: 14) {
                        
                        ForEach(items) { item in
                            
                            GlassCard {
                                
                                HStack {
                                    
                                    Text(item.name)
                                        .font(.headline)
                                    
                                    Spacer()
                                    
                                    Image(systemName:
                                            item.bought
                                          ? "checkmark.circle.fill"
                                          : "circle"
                                    )
                                    .font(.title2)
                                    .onTapGesture {
                                        item.bought.toggle()
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Shopping")
    }
}

