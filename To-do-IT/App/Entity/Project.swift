//
//  Project.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import Foundation
import SwiftUI
import SQLite

struct Project: SwiftUI.View, Identifiable {
    let title: String
    let id: Int64
    
    let connection: Connection

    @State var progress: Double
    @State var allTasks: Double
    
    var body: some SwiftUI.View {
        VStack {
            Text(title).font(.system(size: 20)).frame(maxWidth: .infinity, alignment: .leading).bold()
            if allTasks != 0 {
                Text("Tasks (done/all): \(TaskController(connection: connection).getDoneTasks(projectId: id).count)/\(TaskController(connection: connection).getAllTasks(projectId: id).count)")
                    .frame(maxWidth: .infinity, alignment: .leading).bold()
                ProgressView("", value: progress , total: allTasks).frame(width: 200)
                    .frame(maxWidth: .infinity, alignment: .leading).bold()
            }
            
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color("ProjectColor"))
        .clipShape(.buttonBorder)
               
    }
    
    init(title: String, id: Int64, connection: Connection) {
        self.title = title
        self.id = id
        self.connection = connection
        self.progress = Double(TaskController(connection: connection).getDoneTasks(projectId: id).count)
        self.allTasks =  Double(TaskController(connection: connection).getAllTasks(projectId: id).count)
    }
}
