import SwiftUI
import Charts
import SwiftData

struct ProgressView: View {
    
    @Query private var meds: [Medicine]
    @Query private var tasks: [Task]
    
    var body: some View {
        
        ZStack {
            
            OrbitTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                
                GlassCard {
                    
                    Chart {
                        
                        BarMark(
                            x: .value("Type", "Medicines"),
                            y: .value("Done",
                                      meds.filter{$0.taken}.count
                                     )
                        )
                        
                        BarMark(
                            x: .value("Type", "Tasks"),
                            y: .value("Done",
                                      tasks.filter{$0.completed}.count
                                     )
                        )
                    }
                    .frame(height: 200)
                }
                
                Text("Keep going 💙")
                    .font(.title2.bold())
            }
            .padding()
        }
        .navigationTitle("Progress")
    }
}

