import SwiftUI

struct RowView: View {
    
    let title: String
    let isCompleted: Bool

    var onTaskTapped: () -> Void
    var onDeleteTapped: () -> Void
    var onCompetedTapped: () -> Void
    
    var body: some View {
        
        HStack {
            
            Button {
                onCompetedTapped()
            } label: {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
            }
            .buttonStyle(.borderless)
            
            Button {
                onTaskTapped()
            } label: {
                Text(title)
            }
            .buttonStyle(.borderless)
            
            Spacer()
            
            Button(role: .destructive) {
                onDeleteTapped()
            } label: {
                Text("Delete")
            }
            .buttonStyle(.borderless)
        }
    }
}
