//
//  ProjectsScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import SwiftUI
import SQLite

struct ProjectsScreen: SwiftUI.View {
    
    let workSpaceId: Int64
    let ProjectData: ProjectController
    
    @State var projects: [(title: String, id: Int64)]
    
    var body: some SwiftUI.View {
        VStack{
            Text("Projects: \(projects.count)")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .font(.system(size: 30, weight: .bold))
            
            ZStack {
                TapBarProject(projects: $projects, workSpaceId: workSpaceId, connection: ProjectData.connection)
                
                ProjectList(projects: $projects, ProjectData: .init(connection: ProjectData.connection))
            }.navigationTitle("WorkSpace: \(WorkSpaceController(connection: ProjectData.connection).getWorkSpaceName(workSpaceId: workSpaceId))")
        }
    }
    
    init(workSpaceId: Int64, connection: Connection) {
        self.workSpaceId = workSpaceId
        self.ProjectData = .init(connection: connection)
        projects = ProjectData.getAllProjects(workSpaceId: workSpaceId)
    }
}
