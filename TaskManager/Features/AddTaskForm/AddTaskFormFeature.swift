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
    }
    
    var body: some Reducer<State, Action> {
        BindingReducer()
    }
}
