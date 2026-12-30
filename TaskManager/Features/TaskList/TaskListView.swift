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
