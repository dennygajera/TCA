//
//  TaskListView.swift
//  TaskManager
//
//  Created by Darshan Gajera on 27/12/2026.
//

import SwiftUI
import ComposableArchitecture

struct TaskListView: View  {
    
    let store: StoreOf<TaskListFeature>
    
    var body: some View {
        
        NavigationStack {
            List {
                HStack {
                    Text("\(store.totalTasks) \n Total" )
                    Spacer()
                    Text("\(store.doneItems) \n Done" )
                    Spacer()
                    Text("\(store.pendingItems) \n Pending" )
                }
                
                if store.tasks.count == 0 {
                    ContentUnavailableView()
                } else {
                    ForEach(store.tasks) { task in
                        HStack {
                            Button {
                                store.send(.taskTapped(task.id))
                            } label: {
                                Label(task.name, systemImage: task.isCompleted ? "checkmark.circle.fill" : "circle")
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
                }
        }
    }
}


struct ContentUnavailableView: View {
    var body: some View {
        HStack {
            Spacer()
            VStack(spacing: 10) {
                Image(systemName: "document")

                Text("No tasks available")
                    .fontWeight(.bold)
                
                Text("Tap + add a task.")
                    .foregroundStyle(.gray)
            }
            Spacer()
        }
    }
}
