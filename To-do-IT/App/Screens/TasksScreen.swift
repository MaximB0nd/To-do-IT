//
//  TasksScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import SwiftUI
import SQLite

struct TasksScreen: SwiftUI.View {
 
    @State var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]
    
    let projectId: Int64
    let TaskData: TaskController
    
    var body: some SwiftUI.View {
        VStack{
            
            Text("Tasks: \(tasks.count)")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .font(.system(size: 30, weight: .bold))
            
            ZStack {
                TaskTapBar(projectId: projectId, tasks: $tasks, connection: TaskData.connection)
                
                TaskList(tasks: $tasks, TaskData: .init(connection: TaskData.connection))
            }.navigationTitle("Project: \(ProjectController(connection: TaskData.connection).getProjectName(projectId: projectId))")
        }
        
    }
    
    init(projectId: Int64, connection: Connection) {
        self.TaskData = .init(connection: connection)
        self.projectId = projectId
        self.tasks = TaskData.getAllTasks(projectId: projectId)
    }
}
