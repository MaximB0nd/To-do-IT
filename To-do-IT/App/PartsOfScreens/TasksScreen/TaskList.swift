//
//  TaskList.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import SwiftUI
import SQLite

struct TaskList: SwiftUI.View {
    
    @SwiftUI.Binding var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]
    let TaskData: TaskController
    
    
    
    @State var selectedTask: Int64?
    
    var body: some SwiftUI.View {
        List(tasks, id: \.id) { task in
            
            TaskItem(id: task.id, title: task.title, description: task.description, date: task.date, status: task.isDone, onTapCheckMark: onTapCheckMark, connection: TaskData.connection)
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button("Delete") {
                        TaskData.deleteTask(id: task.id)
                        tasks.remove(at: tasks.firstIndex(where: {$0 == task})!)
                    }.tint(.red)
                    
                }.onTapGesture {
                    selectedTask = task.id
                }
                
        }.scrollContentBackground(.hidden)
        .navigationDestination(item: $selectedTask) { id in
            SubTasksScreen(taskId: id, connection: TaskData.connection)
        }
    }
    
    func onTapCheckMark(id: Int64, status: Bool) {
        TaskData.updateTask(id: id, isDone: status)
        SubTaskController(connection: TaskData.connection).updateAllSubTaskState(taskId: id, isDone: status)
    }
}
