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
