import SwiftUI

@main
struct MoodGardenApp: App {
    @StateObject private var store = MoodStore()

    var body: some Scene {
        WindowGroup {
            MoodListView(store: store)
        }
    }
}
