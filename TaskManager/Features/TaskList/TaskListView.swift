import SwiftUI
import ComposableArchitecture

struct TaskListView: View  {
    
    @Bindable var store: StoreOf<TaskListFeature>
    
    var body: some View {
        
        NavigationStack(path: $store.scope(\.path, action: \.path)) {
            List {
                HStack {
                    Text("\(store.totalTasks) \n Total" )
                    Spacer()
                    Text("\(store.doneItems) \n Done" )
                    Spacer()
                    Text("\(store.pendingItems) \n Pending" )
                }
                
                if store.tasks.isEmpty {
                    ContentUnavailableView(
                        "No tasks available",
                        systemImage: "document",
                        description: Text("Tap + to add a task.")
                    )
                } else {
                    ForEach(store.tasks) { task in
                        RowView(title: task.name, isCompleted: task.isCompleted) {
                            store.send(.taskTapped(task.id))
                        } onDeleteTapped: {
                            store.send(.deleteTapped(task.id))
                        } onCompetedTapped: {
                            store.send(.radioTapped(task.id))
                        }
                    }
                }
                
                RemoteTaskSectionView(store: store.scope(state: \.remoteTasks, action: \.remoteTasks))
            }
            .navigationTitle("My Tasks")
                .toolbar {
                    Button {
                        store.send(.addTapped)
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add task")
                }
        } destination:  { detailStore in
            TaskDetailView(store: detailStore)
        }
        .sheet(item: $store.scope(state: \.addTask, action: \.addTask), content: { store in
            AddTaskFormView(store: store)
        })
    }
}

struct RowView: View {
    
    let title: String
    let isCompleted: Bool

    var onTaskTapped: (()-> Void)? = nil
    var onDeleteTapped: (()-> Void)? = nil
    var onCompetedTapped: (()-> Void)? = nil
    
    var body: some View {
        
        HStack {
            
            Button {
                onCompetedTapped?()
            } label: {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
            }
            .buttonStyle(.borderless)
            
            Button {
                onTaskTapped?()
            } label: {
                Text(title)
            }
            .buttonStyle(.borderless)
            
            Spacer()
            
            Button(role: .destructive) {
                onDeleteTapped?()
            } label: {
                Text("Delete")
            }
            .buttonStyle(.borderless)
        }
    }
}
