import Foundation
import ComposableArchitecture

@Reducer
struct TaskListFeature {
    
    @ObservableState
    struct State: Equatable {
        
        var path = StackState<TaskDetailFeature.State>()
        
        @Presents var addTask: AddTaskFormFeature.State?
        
        var tasks: [TaskItem]
        
        var totalTasks: Int { tasks.count }
        
        var doneItems: Int { tasks.filter(\.isCompleted).count }
        
        var pendingItems: Int { totalTasks - doneItems }
        
        var remoteTasks = RemoteTaskFeature.State()
    }
    
    enum Action {
        case addTask(PresentationAction<AddTaskFormFeature.Action>)
        case addTapped
        case deleteTapped(UUID)
        case radioTapped(UUID)
        case taskTapped(UUID)
        case path(StackAction<TaskDetailFeature.State, TaskDetailFeature.Action>)
        case remoteTasks(RemoteTaskFeature.Action)
    }
    
    @Dependency(\.uuid) var uuid
    
    var body: some Reducer<State, Action> {
        
        Scope(state: \.remoteTasks, action: \.remoteTasks) {
            RemoteTaskFeature()
        }
        
        Reduce { state, action in
            switch action {
            case .addTapped:
                guard state.addTask == nil else {
                    return .none
                }
                state.addTask = .init()
                return .none
                
            case .deleteTapped(let taskId):
                state.tasks.removeAll {$0.id == taskId }
                return .none
                
            case .radioTapped(let taskId):
                guard let index = state.tasks.firstIndex(where: { $0.id == taskId }) else { return .none }
                state.tasks[index].isCompleted.toggle()
                return .none
                
            case .taskTapped(let taskId):
                guard let index = state.tasks.firstIndex(where: { $0.id == taskId }) else { return .none }
                let task = state.tasks[index]
                state.path.append(TaskDetailFeature.State(task: task))
                return .none
            
            case .addTask(.presented(.delegate(.didCancel))):
                state.addTask = nil
                return .none
                
            case let .addTask(.presented(.delegate(.didSave(name, isCompleted)))):
                state.tasks.append(TaskItem(id: uuid(), name: name, isCompleted: isCompleted))
                state.addTask = nil
                return .none
            case .addTask, .path, .remoteTasks:
                   return .none
            }
        }
        .ifLet(\.$addTask, action: \.addTask) {
            AddTaskFormFeature()
        }
        .forEach(\.path, action: \.path) {
            TaskDetailFeature()
        }
    }
}
