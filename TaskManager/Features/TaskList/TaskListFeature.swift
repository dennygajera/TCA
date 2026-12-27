import Foundation
import ComposableArchitecture

@Reducer
struct TaskListFeature {
    
    @ObservableState
    struct State: Equatable {
        
        let draftNameLimit = 40
        
        var draftName = ""
        
        var draftIsComplete: Bool = false
        
        var tasks: [TaskItem]
        
        var totalTasks: Int { tasks.count }
        
        var doneItems: Int { tasks.filter(\.isCompleted).count }
        
        var pendingItems: Int { totalTasks - doneItems }
        
        var isAddTaskPresent: Bool = false
        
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
        case addTapped
        case deleteTapped(UUID)
        case taskTapped(UUID)
        case cancelAddTask
        case saveAddTask
    }
    
    @Dependency(\.uuid) var uuid
    
    var body: some Reducer<State, Action> {
        
        BindingReducer()
        
        Reduce { state, action in
            switch action {
               case .binding:
                   return .none
            case .addTapped:
                guard !state.isAddTaskPresent else {
                    return .none
                }
                state.draftName = ""
                state.draftIsComplete = false
                state.isAddTaskPresent = true
                return .none
                
            case .deleteTapped(let taskId):
                state.tasks.removeAll {$0.id == taskId }
                return .none
                
            case .taskTapped(let taskId):
                guard let index = state.tasks.firstIndex(where: { $0.id == taskId }) else { return .none }
                state.tasks[index].isCompleted.toggle()
                return .none
                
            case .cancelAddTask:
                state.isAddTaskPresent = false
                return .none
                
            case .saveAddTask:
                guard state.isAddTaskPresent, state.canSave else {
                    return .none
                }
                state.tasks.append(TaskItem(id: uuid(), name: state.trimmedDraftName, isCompleted: state.draftIsComplete))
                state.isAddTaskPresent = false
                return .none
            }
        }
    }
}
