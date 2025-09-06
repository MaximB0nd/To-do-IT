//
//  WorkSpace.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 24.05.2025.
//

import SwiftUI
import SQLite

struct WorkSpace: SwiftUI.View, Identifiable {
    let title: String
    let id: Int64
    
    let connection: Connection
    
    var body: some SwiftUI.View {
        VStack {
            Text(title).font(.system(size: 20)).frame(maxWidth: .infinity, alignment: .leading).bold()
            Text("Projects: \(ProjectController(connection: connection).getAllProjects(workSpaceId: id).count)").frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color("WorkSpaceColor"))
        .clipShape(.buttonBorder)
    }
}
