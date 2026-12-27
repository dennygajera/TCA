//
//  TaskListFeature.swift
//  TaskManager
//
//  Created by Darshan Gajera on 27/12/2026.
//

import SwiftUI
import ComposableArchitecture

@Reducer
struct TaskListFeature {
    
    @ObservableState
    struct State: Equatable {
        var tasks: [TaskItem]
        
        var totalTasks: Int { tasks.count }
        
        var doneItems: Int { tasks.filter(\.isCompleted).count }
        
        var pendingItems: Int { totalTasks - doneItems }
    }
    
    enum Action {
        case addTapped
        case deleteTapped(UUID)
        case taskTapped(UUID)
    }
    
    @Dependency(\.uuid) var uuid
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .addTapped:
                state.tasks.append(TaskItem(id: uuid(), name: "New Item"))
                return .none
                
            case .deleteTapped(let taskId):
                state.tasks.removeAll {$0.id == taskId }
                return .none
                
            case .taskTapped(let taskId):
                guard let index = state.tasks.firstIndex(where: { $0.id == taskId }) else { return .none }
                state.tasks[index].isCompleted.toggle()
                return .none
            }
        }
    }
}
