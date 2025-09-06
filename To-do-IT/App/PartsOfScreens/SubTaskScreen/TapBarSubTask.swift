//
//  TapBarSubTask.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI
import SQLite

struct TapBarSubTask: SwiftUI.View {
    
    @SwiftUI.Binding var subTasks: [(title: String, isDone: Bool, id: Int64)]
    @State var isPresented: Bool = false
    
    let taskId: Int64
    let connection: Connection
    
    var body: some SwiftUI.View {
        NavigationStack { }
            .toolbar {
                Image(systemName: "plus.circle.fill")
                    .onTapGesture { isPresented = true }
                    
                    
            }.sheet(isPresented: $isPresented) {
                CreateNewSubTask(taskId: taskId, onDissmiss: {isPresented = false}, onSave: {value in subTasks.append(value)}, SubTaskData: .init(connection: connection))
            }
    }
}
