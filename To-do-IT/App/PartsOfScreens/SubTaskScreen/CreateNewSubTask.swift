//
//  CreateNewSubTask.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI

struct CreateNewSubTask: View {
    
    let taskId: Int64
    let onDissmiss: () -> Void
    let onSave: ((title: String, isDone: Bool, id: Int64)) -> Void
    let SubTaskData: SubTaskController
    
    @State var newSubTaskTitle: String = ""
    @State var isDone = false
    
    var body: some View {
        VStack{
            Group {
                TextField("title", text: $newSubTaskTitle)
                    .font(.system(size: 20))
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                Toggle("Done", isOn: $isDone)
                Button("Create subtask"){
                    saveNewSubTask()
                }
            }.padding(EdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 20))
        }.presentationDetents([.height(200)])
    }
    
    func saveNewSubTask(){
        if !newSubTaskTitle.isEmpty{
            let newId = SubTaskData.getNewSubTaskId()
            SubTaskData.addSubTask(subTaskId: newId, title: newSubTaskTitle, isDone: isDone, taskId: taskId)
            onSave((title: newSubTaskTitle, isDone: isDone, id: newId))
            onDissmiss()
        }
    }
}
