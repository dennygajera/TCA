import SwiftUI
import ComposableArchitecture

struct AddTaskFormView: View {
    
    @Bindable var store: StoreOf<TaskListFeature>
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Draft name", text: $store.draftName)
                
                Toggle("Mark as completed", isOn: $store.draftIsComplete)
            }
            
            .navigationTitle("Add new task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        store.send(.cancelAddTask)
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        store.send(.saveAddTask)
                    }
                    .disabled(!store.canSave)
                }
            }
        }
    }
}
