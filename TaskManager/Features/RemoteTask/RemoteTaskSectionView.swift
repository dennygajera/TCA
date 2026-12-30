import SwiftUI
import ComposableArchitecture

struct RemoteTaskSectionView: View {
    
    let store: StoreOf<RemoteTaskFeature>
    
    var body: some View {
        
        switch store.phase {
        case .ideal:
            Button {
                store.send(.loadTaskTapped)
            } label: {
                Text("Load Tasks")
            }
        case .loading:
            ProgressView("Loading…")
        case .loaded(let tasks):
            
            if tasks.count == 0 {
                Text("No Tasks available")
                Button("Reload") {
                    store.send(.loadTaskTapped)
                }
            }
            
            ForEach(tasks) { task in
                RowView(title: task.title, isCompleted: task.completed) {
                    store.send(.taskTapped(task.id))
                } onDeleteTapped: {
                    store.send(.deleteTapped(task.id))
                } onCompetedTapped: {
                    store.send(.completionTapped(task.id))
                }
            }
        case .error(let message):
            Text(message)
                .foregroundStyle(.red)
            
            Button {
                store.send(.loadTaskTapped)
            } label: {
                Text("Retry")
            }
        }
    }
}
