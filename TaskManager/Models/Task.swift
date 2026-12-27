import Foundation

struct TaskItem: Identifiable, Equatable{
    let id: UUID
    let name: String
    var isCompleted: Bool = false
}
