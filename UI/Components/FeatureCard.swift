import SwiftUI

struct FeatureCard<Destination: View>: View {
    
    let icon: String
    let title: String
    let color: Color
    let destination: Destination
    
    var body: some View {
        
        NavigationLink {
            
            destination
            
        } label: {
            
            GlassCard {
                
                VStack(spacing: 14) {
                    
                    Image(systemName: icon)
                        .font(.system(size: 34))
                        .foregroundStyle(color)
                    
                    Text(title)
                        .font(.headline)
                }
                .frame(height: 130)
            }
        }
        .buttonStyle(.plain)
    }
}

