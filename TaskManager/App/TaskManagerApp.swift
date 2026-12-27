import SwiftUI
import Foundation
import ComposableArchitecture


@main struct MyApp: App {
    
    private static let tasks = [TaskItem(id: UUID(), name: "1st Item"), .init(id: UUID(), name: "2nd item"), .init(id: UUID(), name: "3rd Item")]
    
    private static let store = Store(initialState: TaskListFeature.State(tasks: Self.tasks)) {
        TaskListFeature()
    }
    
    var body: some Scene {
        WindowGroup {
            TaskListView(store: Self.store)
        }
    }
}
