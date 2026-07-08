import XCTest
@testable import MoodGardenSwiftUI

final class MoodStoreTests: XCTestCase {
    private var defaults: UserDefaults!

    override func setUp() {
        super.setUp()
        defaults = UserDefaults(suiteName: "MoodStoreTests-\(UUID().uuidString)")
    }

    func testAddTrimsNoteAndSavesEntry() {
        let store = MoodStore(storageKey: "test", userDefaults: defaults)

        store.add(mood: .great, note: "  productive day  ")

        XCTAssertEqual(store.entries.count, 1)
        XCTAssertEqual(store.entries.first?.note, "productive day")
        XCTAssertEqual(store.entries.first?.mood, .great)
    }

    func testWeeklyAverageUsesRecentEntries() {
        let store = MoodStore(storageKey: "test", userDefaults: defaults)
        let oldDate = Calendar.current.date(byAdding: .day, value: -10, to: Date())!

        store.add(mood: .awful, note: "old", date: oldDate)
        store.add(mood: .good, note: "today")
        store.add(mood: .great, note: "today")

        XCTAssertEqual(store.weeklyAverage, 4.5, accuracy: 0.01)
    }
}
