import Foundation

struct RemoteTask: Decodable, Equatable, Identifiable {
    let id: Int
    let title: String
    let completed: Bool
}
