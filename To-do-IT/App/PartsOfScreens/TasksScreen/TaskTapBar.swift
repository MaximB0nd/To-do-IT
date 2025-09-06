//
//  TaskTapBar.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI
import SQLite

struct TaskTapBar: SwiftUI.View {
    
    let projectId: Int64
    @SwiftUI.Binding var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]
    
    
    @SwiftUI.State var selectedNewTask = false
    
    let connection: Connection
   
    var body: some SwiftUI.View {
        NavigationStack { }
            .toolbar {
                ToolbarItem {
                    Image(systemName: "pencil.tip.crop.circle.badge.plus.fill")
                        .onTapGesture {selectedNewTask = true}
                }
            }.sheet(isPresented: $selectedNewTask) {
                CreateNewTask(projectId: projectId, tasks: $tasks, TaskData: .init(connection: connection), onDismiss: {selectedNewTask = false}, onSave: {task in tasks.append(task)})
            }
    }
}
