//
//  SubTasksScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI
import SQLite

struct SubTasksScreen: SwiftUI.View {
    
    let taskId: Int64
    let SubTaskData: SubTaskController
    
    let description: String
    @State var subTasks: [(title: String, isDone: Bool, id: Int64)]
    
    var body: some SwiftUI.View {
        VStack{
            
            if description != "" {
                Text("Description:")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 20)
                    .font(.system(size: 30, weight: .bold))
                    .underline()
                
                Text(description)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 20)
                    .font(.system(size: 25, weight: .bold))
            }
            
            Text("SubTasks: \(subTasks.count)")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .font(.system(size: 20, weight: .bold))
            
            ZStack {
                
                TapBarSubTask(subTasks: $subTasks, taskId: taskId, connection: SubTaskData.connection)
                
                SubTaskList(subTasks: $subTasks, SubTaskData: .init(connection: SubTaskData.connection))
            }.navigationTitle("Task: \(TaskController(connection: SubTaskData.connection).getTaskName(id: taskId))")
        }
    }
    
    init(taskId: Int64, connection: Connection) {
        self.taskId = taskId
        self.SubTaskData = .init(connection: connection)
        self.subTasks = SubTaskData.getAllSubTasks(for: taskId)
        self.description = TaskController(connection: connection).getDescription(id: taskId)
    }
    
}
