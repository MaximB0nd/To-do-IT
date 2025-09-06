//
//  TodayTasksScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 17.05.2025.
//

import SwiftUI
import SQLite

struct TodayTasksScreen: SwiftUI.View {
    
    @SwiftUI.Binding var selectedWorkSpaceId: Int64?
    @SwiftUI.Binding var workSpaces: [(title: String, id: Int64)]
    @State var tasks = [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]()
    
    @State var date = Date.now
    
    let connection: Connection

    var body: some SwiftUI.View {
        VStack{
            DateChoosing(date: $date)
            
            ZStack{
                TapBarTodayTasks(selectedWorkSpaceId: $selectedWorkSpaceId, WorkSpaceData: .init(connection: connection))
                TodayTaskList(tasks: $tasks, selectedWorkSpaceId: $selectedWorkSpaceId, workSpaces: $workSpaces, connection: connection, date: $date)
            }
        }
    }
}


