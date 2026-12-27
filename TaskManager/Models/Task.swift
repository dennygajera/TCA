import SwiftUI

struct Task: Identifiable, Equatable{
    let id: UUID = UUID()
    let name: String
    var isCompleted: Bool = false
}
