import SwiftUI

struct ChatBubble: View {
    
    let message: ChatMessage
    var onOptionTap: ((String) -> Void)?
    
    var body: some View {
        
        VStack(alignment: message.isUser ? .trailing : .leading, spacing: 8) {
            
            Text(message.text)
                .padding(14)
                .background(bubbleColor)
                .foregroundStyle(textColor)
                .clipShape(RoundedRectangle(cornerRadius: 18))
            
            // Options
            if let options = message.options {
                
                ForEach(options, id: \.self) { option in
                    
                    Button {
                        onOptionTap?(option)
                    } label: {
                        
                        HStack {
                            Text(option)
                                .fontWeight(.medium)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .foregroundColor(.blue)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: alignment)
        .id(message.id)
    }
    
    private var alignment: Alignment {
        message.isUser ? .trailing : .leading
    }
    
    private var bubbleColor: Color {
        message.isUser ? .blue : Color(.systemGray5)
    }

    private var textColor: Color {
        message.isUser ? .white : .primary
    }
}

