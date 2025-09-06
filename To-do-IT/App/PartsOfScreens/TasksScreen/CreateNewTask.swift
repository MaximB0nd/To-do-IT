//
//  CreateNewTask.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import SwiftUI

struct CreateNewTask: View {
    
    let projectId: Int64
    
    @Binding var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]
    
    @State var taskTitle: String = ""
    @State var taskDescription: String = ""
    @State var isDone: Bool = false
    @State var date: Date = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
    
    let TaskData: TaskController
    let onDismiss: () -> Void
    let onSave: ((id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)) -> Void
    
    var body: some View {
        
        VStack{
            
            Group {
                TextField("Title of task", text: $taskTitle)
                ScrollView {
                    TextField("Description", text: $taskDescription, axis: .vertical)
                }.frame(maxWidth: .infinity, maxHeight: 100)
                DatePicker("Date", selection: $date)
                Toggle("Done", isOn: $isDone)
            }.padding(20)
                .font(.system(size: 20))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            
            Button("Create task") {
                createTask()
            }
            
        }
        .presentationDetents([.fraction(0.55), .fraction(0.75)])
        
    }
    
    func createTask() {
        if !taskTitle.isEmpty {
            let newId = TaskData.getNewTaskId()
            let task = (id: newId, projectId: projectId, title: taskTitle, description: taskDescription, date: date, isDone: isDone)
            TaskData.addTask(task: task)
            onSave(task)
            onDismiss()
        }
    }
}
