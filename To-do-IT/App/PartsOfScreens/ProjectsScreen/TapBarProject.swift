//
//  TapBarProject.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI
import SQLite

struct TapBarProject: SwiftUI.View {
    
    @SwiftUI.State var selectedNewProject = false
    @SwiftUI.Binding var projects: [(title: String, id: Int64)]
    
    let workSpaceId: Int64
    let connection: Connection
    
        
    var body: some SwiftUI.View {
        NavigationStack { }
            .toolbar {
                Image(systemName: "document.badge.plus.fill")
                    .onTapGesture {
                        selectedNewProject = true
                    }
            .sheet(isPresented: $selectedNewProject) {
                CreateNewProject(workSpaceId: workSpaceId, connection: connection,
                                 onDismiss: {selectedNewProject = false},
                                 onSave: {project in projects.append(project)})
            }
            }
    }
}

