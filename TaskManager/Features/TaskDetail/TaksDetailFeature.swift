import ComposableArchitecture
import Foundation

@Reducer
struct TaskDetailFeature {
    
    @ObservableState
    struct State: Equatable {
        let task: TaskItem
    }
    
    enum Action {
    }
    
    var body: some Reducer<State, Action> {
        EmptyReducer()
    }
}
