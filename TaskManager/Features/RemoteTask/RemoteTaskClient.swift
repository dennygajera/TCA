import Foundation
import ComposableArchitecture

@DependencyClient
struct RemoteTaskClient {
    var fetch: @Sendable () async throws -> [RemoteTask]
}

extension RemoteTaskClient: DependencyKey {
    
    static let liveValue = Self {
        try await RemoteTaskAPI.fetch()
    }
    
    static let testValue = Self()
    
    static let previewValue = Self {
        [
            RemoteTask(
                id: 1,
                title: "Preview task",
                completed: false
            )
        ]
    }
}

extension DependencyValues {
    var remoteTaskClient: RemoteTaskClient {
        get {
            self[RemoteTaskClient.self]
        }
        
        set {
            self[RemoteTaskClient.self] = newValue
        }
    }
}
