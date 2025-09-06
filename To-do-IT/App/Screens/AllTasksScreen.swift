//
//  AllTasksScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 28.05.2025.
//

import SwiftUI
import SQLite

struct AllTasksScreen: SwiftUI.View {
    
    @State var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)] = []
    
    @SwiftUI.Binding var selectedWorkSpaceId: Int64?
    @SwiftUI.Binding var workSpaces: [(title: String, id: Int64)]
    
    let connection: Connection
    
    
    var body: some SwiftUI.View {
        ZStack {
            AllTasksList(tasks: $tasks, selectedWorkSpaceId: $selectedWorkSpaceId, workSpaces: $workSpaces, connection: connection)
        }
    }
}
