import SwiftUI

struct QuickButton: View {
    
    let title: String
    let icon: String
    let action: () -> Void
    
    var body: some View {
        
        Button(action: action) {
            
            VStack(spacing: 6) {
                
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.white)
                
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(OrbitTheme.blue)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}

