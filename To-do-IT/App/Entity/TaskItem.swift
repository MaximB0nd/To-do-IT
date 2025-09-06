//
//  Task.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 17.05.2025.
//

import SwiftUI
import SQLite

struct TaskItem: SwiftUI.View {
    let id: Int64
    let title: String
    let description: String
    let date: Date
    @State var status: Bool
    
    @State var subTasks: [(title: String, isDone: Bool, id: Int64)]
    
    let connection: Connection
    
    let SubTaskData: SubTaskController
    
    let onTapCheckMark: (Int64, Bool) -> Void
    
    @State var isPresent = false
    
    
    var body: some SwiftUI.View {
        VStack(spacing: 0) {
            HStack {
                Text("\(Calendar.current.component(.hour, from: date)):\(Calendar.current.component(.minute, from: date)):\(Calendar.current.component(.second, from: date))")
                    .padding(20)
                Image(systemName: status ? "checkmark.circle.fill" : "circle")
                    .onTapGesture {
                        status = !status
                        onTapCheckMark(id, status)
                    }
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.headline)
                        .strikethrough(status)
                    Text(description)
                        .font(.caption)
                        .strikethrough(status)
                }
                Spacer()
                if subTasks.count > 0 {
                    Image(systemName: isPresent ? "chevron.down" : "chevron.up")
                        .onTapGesture {
                            isPresent = !isPresent
                        }
                }
                Text("\(date)")
            }
            if isPresent {
                VStack{
                    ForEach(subTasks, id: \.id) { subTaskInfo in
                        SubTask(id: subTaskInfo.id, title: subTaskInfo.title, status: subTaskInfo.isDone, onTapCheckMark: {id, status in SubTaskData.updateSubTask(id: id, isDone: status)})
                    }
                }.padding(30)
                .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 20)
                    .cornerRadius(20)
                    .padding(.top, 30)
            }
        }
        .padding(20)
        .background(Color("TaskColor"))
        .clipShape(.buttonBorder)
    }
    
    init(id: Int64, title: String, description: String, date: Date, status: Bool, onTapCheckMark: @escaping (Int64, Bool) -> Void, connection: Connection) {
        self.id = id
        self.title = title
        self.description = description
        self.date = date
        self.status = status
        self.onTapCheckMark = onTapCheckMark
        self.connection = connection
        self.SubTaskData = .init(connection: connection)
        self.subTasks = SubTaskController(connection: connection).getAllSubTasks(for: id)
    }
}
