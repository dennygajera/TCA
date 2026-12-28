import SwiftUI
import ComposableArchitecture

struct AddTaskFormView: View {
    
    @Bindable var store: StoreOf<AddTaskFormFeature>
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    HStack {
                        TextField("Draft name", text: $store.draftName)
                        Text("\(store.draftName.count)/\(store.draftNameLimit)")
                            .foregroundStyle(!store.isDraftNameWithinLimit ? .red : .gray)
                            .fontWeight(.light)
                            .font(.caption)
                    }
                    Toggle("Mark as completed", isOn: $store.draftIsComplete)
                }
                if !store.isDraftNameWithinLimit {
                    Text("max \(store.draftNameLimit) characters are allowed")
                        .foregroundStyle(.red)
                }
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
