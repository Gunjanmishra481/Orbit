import SwiftUI

struct OverviewRow: View {
    
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        
        GlassCard {
            
            HStack(spacing: 14) {
                
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.blue)
                    .frame(width: 36)
                
                VStack(alignment: .leading) {
                    
                    Text(title)
                        .font(.headline)
                    
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundStyle(.gray)
            }
        }
    }
}

