import SwiftUI
import SwiftData
import UIKit

struct ChatView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @StateObject
    private var viewModel = ChatViewModel()
    
    @State private var input = ""
    
    var body: some View {
        
        VStack {
            
            ScrollViewReader { proxy in
                
                ScrollView {
                    
                    VStack(spacing: 12) {
                        
                        ForEach(viewModel.messages) { msg in
                            ChatBubble(message: msg)
                        }
                    }
                    .padding()
                }
                .onChange(of: viewModel.messages.count) { _ in
                    
                    if let last = viewModel.messages.last {
                        withAnimation {
                            proxy.scrollTo(last.id)
                        }
                    }
                }
            }
            
            Divider()
            
            inputBar
        }
        .navigationTitle("Assistant")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            
            // Inject real context
            viewModel.setContext(context)
        }
    }
    
    // MARK: - Input Bar
    
    var inputBar: some View {
        
        HStack {
            
            TextField("Type a message...", text: $input)
            
            Button {
                sendMessage()
            } label: {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(.ultraThinMaterial)
    }
    
    // MARK: - Send Message
    
    func sendMessage() {
        
        let trimmed = input
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmed.isEmpty else { return }
        
        // User message
        let userMsg = ChatMessage(
            text: trimmed,
            isUser: true
        )
        
        viewModel.addMessage(userMsg)
        
        // Get context
        let tasks = viewModel.fetchTasks()
        
        let chatContext = ChatContext(
            hasTasks: !tasks.isEmpty
        )
        
        let intent = IntentDetector.detect(from: trimmed)
        
        let response = ResponseGenerator.reply(
            for: intent,
            context: chatContext
        )
        
        handleResponse(response)
        
        input = ""
    }
    
    // MARK: - Handle Response
    
    func handleResponse(_ response: ChatResponse) {
        
        switch response {
            
        case .simple(let text):
            
            viewModel.addMessage(
                ChatMessage(text: text, isUser: false)
            )
            
            
        case .showContacts:
            showContacts()
            
            
        case .showSchedule:
            showSchedule()
            
            
        case .suggestPlans:
            showSuggestions()
        }
    }
    
    // MARK: - Contacts
    
    func showContacts() {
        
        let contacts = viewModel.fetchContacts()
        
        viewModel.addMessage(
            ChatMessage(
                text: "Who would you like to call?",
                isUser: false
            )
        )
        
        for contact in contacts {
            
            viewModel.addMessage(
                ChatMessage(
                    text: "📞 \(contact.name): \(contact.phone)",
                    isUser: false
                )
            )
        }
    }
    
    // MARK: - Schedule
    
    func showSchedule() {
        
        let tasks = viewModel.fetchTasks()
        
        viewModel.addMessage(
            ChatMessage(
                text: "Here’s your upcoming schedule:",
                isUser: false
            )
        )
        
        for task in tasks.prefix(3) {
            
            viewModel.addMessage(
                ChatMessage(
                    text: "📅 \(task.title) - \(task.date.formatted())",
                    isUser: false
                )
            )
        }
    }
    
    // MARK: - Suggestions
    
    func showSuggestions() {
        
        let ideas = [
            "🚶 Evening walk in the park",
            "☕ Visit a friend",
            "📖 Read a book",
            "🛕 Visit temple",
            "🛒 Go shopping",
            "🎵 Listen to music"
        ]
        
        viewModel.addMessage(
            ChatMessage(
                text: "Here are some ideas for you:",
                isUser: false
            )
        )
        
        for idea in ideas {
            
            viewModel.addMessage(
                ChatMessage(
                    text: idea,
                    isUser: false
                )
            )
        }
    }
}

