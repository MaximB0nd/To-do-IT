//
//  ProjectList.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import SwiftUI

struct ProjectList: View {
    
    @Binding var projects: [(title: String, id: Int64)]
    @State var selectedProjectId: Int64?
    
    let ProjectData: ProjectController
    
    var body: some View {
        List(projects, id: \.id) { projectInfo in
            
            Project(title: projectInfo.title, id: projectInfo.id, connection: ProjectData.connection)
                .onTapGesture {
                    selectedProjectId = projectInfo.id
                }.swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button("Delete") {
                        projects.remove(at: projects.firstIndex(where: {$0.id == projectInfo.id})!)
                        ProjectData.deleteProject(projectId: projectInfo.id)
                        
                    }.tint(.red)
                }
            }.scrollContentBackground(.hidden)
        .navigationDestination(item: $selectedProjectId) { projectId in
                    TasksScreen(projectId: projectId, connection: ProjectData.connection)
        }
    }
}
