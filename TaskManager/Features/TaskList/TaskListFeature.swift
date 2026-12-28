import Foundation
import ComposableArchitecture

@Reducer
struct TaskListFeature {
    
    @ObservableState
    struct State: Equatable {
        
        var addTask = AddTaskFormFeature.State()
        
        var tasks: [TaskItem]
        
        var totalTasks: Int { tasks.count }
        
        var doneItems: Int { tasks.filter(\.isCompleted).count }
        
        var pendingItems: Int { totalTasks - doneItems }
        
        var isAddTaskPresent: Bool = false
    }
    
    enum Action: BindableAction {
        case addTask(AddTaskFormFeature.Action)
        case binding(BindingAction<State>)
        case addTapped
        case deleteTapped(UUID)
        case taskTapped(UUID)
    }
    
    @Dependency(\.uuid) var uuid
    
    var body: some Reducer<State, Action> {
        
        BindingReducer()
        
        Scope(state: \.addTask, action: \.addTask) {
            AddTaskFormFeature()
        }
        
        Reduce { state, action in
            switch action {
            case .addTapped:
                guard !state.isAddTaskPresent else {
                    return .none
                }
                state.addTask = AddTaskFormFeature.State()
                state.isAddTaskPresent = true
                return .none
                
            case .deleteTapped(let taskId):
                state.tasks.removeAll {$0.id == taskId }
                return .none
                
            case .taskTapped(let taskId):
                guard let index = state.tasks.firstIndex(where: { $0.id == taskId }) else { return .none }
                state.tasks[index].isCompleted.toggle()
                return .none
                
            case .addTask(.cancelAddTask):
                state.isAddTaskPresent = false
                return .none
                
            case .addTask(.saveAddTask):
                guard state.isAddTaskPresent, state.addTask.canSave else {
                    return .none
                }
                state.tasks.append(TaskItem(id: uuid(), name: state.addTask.trimmedDraftName, isCompleted: state .addTask.draftIsComplete))
                state.isAddTaskPresent = false
                return .none
            case .addTask, .binding:
                   return .none
            }
        }
    }
}
