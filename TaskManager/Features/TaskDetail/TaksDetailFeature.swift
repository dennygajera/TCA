import ComposableArchitecture
import Foundation

@Reducer
struct TaskDetailFeature {
    
    @ObservableState
    struct State: Equatable {
        let task: TaskItem
    }
    
    enum Action {
        case backTapped
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .backTapped:
                return .none
            }
        }
    }
}
