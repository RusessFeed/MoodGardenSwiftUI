import Foundation

enum Mood: Int, CaseIterable, Codable, Identifiable {
    case awful = 1
    case bad
    case normal
    case good
    case great

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .awful: return "Очень плохо"
        case .bad: return "Плохо"
        case .normal: return "Нормально"
        case .good: return "Хорошо"
        case .great: return "Отлично"
        }
    }

    var emoji: String {
        switch self {
        case .awful: return "😣"
        case .bad: return "🙁"
        case .normal: return "😐"
        case .good: return "🙂"
        case .great: return "🌟"
        }
    }
}

struct MoodEntry: Identifiable, Codable, Equatable {
    let id: UUID
    var mood: Mood
    var note: String
    var date: Date

    init(id: UUID = UUID(), mood: Mood, note: String, date: Date = Date()) {
        self.id = id
        self.mood = mood
        self.note = note
        self.date = date
    }
}
