import SwiftUI
import ComposableArchitecture

struct TaskDetailView: View {
    
    let store: StoreOf<TaskDetailFeature>
    
    var body: some View {
        VStack {
            
            Text(store.state.task.name)
            
            Toggle(isOn: .constant(store.task.isCompleted)) {
                Text("Is Completed")
            }
        }
    }
}
