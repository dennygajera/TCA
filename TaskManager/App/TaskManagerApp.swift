import SwiftUI
import Foundation
import ComposableArchitecture


@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            TaskListView(store: Store(initialState: TaskListFeature.State(tasks: []), reducer: {
                TaskListFeature()
            }))
        }
    }
}
