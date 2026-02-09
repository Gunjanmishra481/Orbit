import SwiftUI
import SwiftData

struct ChatView: View {
    
    @Environment(\.modelContext)
    private var context
    
    @State private var messages: [ChatMessage] = []
    @State private var input = ""
    
    var body: some View {
        
        VStack {
            
            ScrollViewReader { proxy in
                
                ScrollView {
                    
                    VStack(spacing: 14) {
                        
                        ForEach(messages) { msg in
                            
                            ChatBubble(message: msg) { option in
                                handleOption(option)
                            }
                            .id(msg.id)
                        }
                    }
                    .padding()
                }
                
                // New iOS 17 safe onChange
                .onChange(of: messages) {
                    if let last = messages.last {
                        withAnimation {
                            proxy.scrollTo(last.id, anchor: .bottom)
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
            loadMessages()
            greetingIfNeeded()
        }
    }
    
    // MARK: - Input Bar
    
    private var inputBar: some View {
        
        HStack {
            
            TextField("Write here…", text: $input)
            
            Button {
                send()
            } label: {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(.ultraThinMaterial)
    }
    
    // MARK: - Load Messages
    
    private func loadMessages() {
        
        let descriptor = FetchDescriptor<ChatMessage>(
            sortBy: [SortDescriptor(\.timestamp)]
        )
        
        if let result = try? context.fetch(descriptor) {
            messages = result
        }
    }
    
    // MARK: - Greeting
    
    private func greetingIfNeeded() {
        
        guard messages.isEmpty else { return }
        
        addBot("Hi 👋 I’m Orbit. How can I support you today?")
    }
    
    // MARK: - Send
    
    private func send() {
        
        let text = input.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !text.isEmpty else { return }
        
        addUser(text)
        process(text)
        
        input = ""
    }
    
    // MARK: - Message Helpers
    
    private func addUser(_ text: String) {
        
        let msg = ChatMessage(text: text, isUser: true)
        save(msg)
    }
    
    private func addBot(_ text: String, options: [String]? = nil) {
        
        let msg = ChatMessage(
            text: text,
            isUser: false,
            options: options
        )
        
        save(msg)
    }
    
    private func save(_ msg: ChatMessage) {
        
        context.insert(msg)
        try? context.save()
        
        messages.append(msg)
    }
    
    // MARK: - AI Brain
    
    private func process(_ text: String) {
        
        let lower = text.lowercased()
        
        if lower.contains("help") {
            
            addBot(
                "I can help you with daily tasks.",
                options: [
                    "📞 Call someone",
                    "📅 Check my schedule",
                    "💊 My medicines",
                    "🌤 Plan my day"
                ]
            )
        }
        
        else if lower.contains("sleep") {
            
            addBot(
                "Would you like a bedtime reminder?",
                options: [
                    "Yes, please",
                    "Wake me at usual time",
                    "No thanks"
                ]
            )
        }
        
        else if lower.contains("shop") {
            
            addBot(
                "Where would you like to shop?",
                options: [
                    "Kirana Store",
                    "Apollo Pharmacy",
                    "Local Bazaar",
                    "General Store"
                ]
            )
        }
        
        else {
            
            addBot("Alright 🙂 Tell me more.")
        }
    }
    
    // MARK: - Option Handler
    
    private func handleOption(_ option: String) {
        
        addUser(option)
        
        switch option {
            
        case "📞 Call someone":
            showContacts()
            
        case "📅 Check my schedule":
            showSchedule()
            
        case "💊 My medicines":
            showMedicines()
            
        case "🌤 Plan my day":
            suggestPlans()
            
        case "Yes, please":
            addBot("Okay 😊 I’ll remind you tonight.")
            
        case "Wake me at usual time":
            addBot("Done 👍 I’ll wake you up as usual.")
            
        case "No thanks":
            addBot("No problem. I’m here if you need me.")
            
        default:
            addBot("Got it 👍")
        }
    }
    
    // MARK: - Features
    
    private func showContacts() {
        
        let contacts = try? context.fetch(
            FetchDescriptor<FavoriteContact>()
        )
        
        guard let contacts, !contacts.isEmpty else {
            addBot("You don’t have any saved contacts yet.")
            return
        }
        
        addBot("Who would you like to call?")
        
        for c in contacts {
            
            addBot(
                "\(c.name) — \(c.phone)",
                options: ["Call \(c.name)"]
            )
        }
    }
    
    private func showSchedule() {
        
        let tasks = try? context.fetch(
            FetchDescriptor<Task>()
        )
        
        guard let tasks, !tasks.isEmpty else {
            addBot("You’re free today 🎉")
            return
        }
        
        addBot("Here’s what’s coming up:")
        
        for t in tasks.prefix(3) {
            
            let time = t.dueDate.formatted(
                .dateTime.hour().minute()
            )
            
            addBot("• \(t.title) at \(time)")
        }
    }
    
    private func showMedicines() {
        
        let meds = try? context.fetch(
            FetchDescriptor<Medicine>()
        )
        
        guard let meds, !meds.isEmpty else {
            addBot("You haven’t added any medicines yet.")
            return
        }
        
        addBot("Here’s your medicine list:")
        
        for m in meds {
            
            addBot("💊 \(m.name) — \(m.dosage)")
        }
        
        addBot("I’ll remind you on time 😊")
    }
    
    private func suggestPlans() {
        
        let ideas = [
            "Take a calm evening walk",
            "Visit a friend for tea",
            "Read something relaxing",
            "Spend time with family",
            "Listen to your favorite music"
        ]
        
        addBot("Here are some ideas:")
        
        for idea in ideas {
            addBot("• \(idea)")
        }
    }
}

