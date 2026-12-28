import Foundation
import ComposableArchitecture

@Reducer
struct AddTaskFormFeature {
    
    @ObservableState
    struct State: Equatable {
        let draftNameLimit = 40
        
        var draftName = ""
        
        var draftIsComplete: Bool = false
        
        var canSave: Bool {
            !trimmedDraftName.isEmpty && isDraftNameWithinLimit
        }
        
        var trimmedDraftName: String {
            draftName.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        
        var isDraftNameWithinLimit: Bool {
            trimmedDraftName.count <= draftNameLimit
        }
    }
    
    enum Action: BindableAction {
        case binding(BindingAction<State>)
        case cancelAddTask
        case saveAddTask
        
        case delegate(Delegate)
        
        enum Delegate {
            case didSave(name: String, isCompleted: Bool)
            case didCancel
        }
    }
    
    var body: some Reducer<State, Action> {
        
        BindingReducer()
        
        Reduce { state, action in
            switch action {
            case .saveAddTask:
                guard state.canSave else {
                    return .none
                }
                
                return .send(.delegate(.didSave(name: state.trimmedDraftName, isCompleted: state.draftIsComplete)))
                
            case .cancelAddTask:
                return .send(.delegate(.didCancel))
                
            case .binding, .delegate:
                return .none
            }
        }
    }
}
