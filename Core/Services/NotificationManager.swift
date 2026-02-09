import UserNotifications

class NotificationManager {
    
    static let shared = NotificationManager()
    
    func requestPermission() {
        
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }
    
    func scheduleMedicineReminder(
        name: String,
        time: Date
    ) {
        
        let content = UNMutableNotificationContent()
        
        content.title = "Medicine Reminder"
        content.body = "Time to take \(name)"
        
        let trigger = UNCalendarNotificationTrigger(
            dateMatching: Calendar.current
                .dateComponents([.hour, .minute], from: time),
            repeats: true
        )
        
        let id = UUID().uuidString
        
        let request = UNNotificationRequest(
            identifier: id,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current()
            .add(request)
    }
}

