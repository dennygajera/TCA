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
                        HStack {
                            Button {
                                store.send(.radioTapped(task.id))
                            } label: {
                                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                            }
                            .buttonStyle(.borderless)
                            
                            Button {
                                store.send(.taskTapped(task.id))
                            } label: {
                                Text(task.name)
                            }
                            .buttonStyle(.borderless)
                            
                            Spacer()
                            
                            Button(role: .destructive) {
                                store.send(.deleteTapped(task.id))
                            } label: {
                                Text("Delete")
                            }
                            .buttonStyle(.borderless)
                        }
                    }
                }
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

