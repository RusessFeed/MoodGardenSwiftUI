import Foundation

final class MoodStore: ObservableObject {
    @Published private(set) var entries: [MoodEntry] = []

    private let storageKey: String
    private let userDefaults: UserDefaults
    private let calendar: Calendar

    init(
        storageKey: String = "mood_entries",
        userDefaults: UserDefaults = .standard,
        calendar: Calendar = .current
    ) {
        self.storageKey = storageKey
        self.userDefaults = userDefaults
        self.calendar = calendar
        load()
    }

    var sortedEntries: [MoodEntry] {
        entries.sorted { $0.date > $1.date }
    }

    var weeklyAverage: Double {
        let startDate = calendar.date(byAdding: .day, value: -6, to: Date()) ?? Date()
        let recentEntries = entries.filter { $0.date >= startDate }
        guard recentEntries.isEmpty == false else { return 0 }
        let total = recentEntries.reduce(0) { $0 + $1.mood.rawValue }
        return Double(total) / Double(recentEntries.count)
    }

    func add(mood: Mood, note: String, date: Date = Date()) {
        let cleanNote = note.trimmingCharacters(in: .whitespacesAndNewlines)
        entries.append(MoodEntry(mood: mood, note: cleanNote, date: date))
        save()
    }

    func delete(at offsets: IndexSet) {
        let ids = offsets.map { sortedEntries[$0].id }
        entries.removeAll { ids.contains($0.id) }
        save()
    }

    func resetForTests() {
        entries = []
        save()
    }

    private func load() {
        guard let data = userDefaults.data(forKey: storageKey) else { return }
        entries = (try? JSONDecoder().decode([MoodEntry].self, from: data)) ?? []
    }

    private func save() {
        let data = try? JSONEncoder().encode(entries)
        userDefaults.set(data, forKey: storageKey)
    }
}
