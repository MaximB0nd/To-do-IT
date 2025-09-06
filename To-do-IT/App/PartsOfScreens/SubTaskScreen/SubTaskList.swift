//
//  SubTaskList.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI

struct SubTaskList: View {
    
    @Binding var subTasks: [(title: String, isDone: Bool, id: Int64)]
    let SubTaskData: SubTaskController
    
    var body: some View {
        List(subTasks, id: \.id) { subTaskInfo in
            SubTask(id: subTaskInfo.id, title: subTaskInfo.title, status: subTaskInfo.isDone, onTapCheckMark: {id, status in SubTaskData.updateSubTask(id: id, isDone: status)})
                .swipeActions{
                    Button("Delete") {
                        SubTaskData.deleteSubTask(id: subTaskInfo.id)
                        subTasks.remove(at: subTasks.firstIndex(where: {$0 == subTaskInfo})!)
                    }.tint(.red)
                }
        }.scrollContentBackground(.hidden)
    }
}
