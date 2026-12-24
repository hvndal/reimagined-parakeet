import SwiftUI

@main
struct ParakeetApp: App {
    @StateObject private var store = PromptStore()

    var body: some Scene {
        WindowGroup {
            FeedView()
                .environmentObject(store)
        }
    }
}
