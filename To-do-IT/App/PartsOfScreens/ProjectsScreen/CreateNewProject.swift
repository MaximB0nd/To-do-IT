//
//  CreateNewProject.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import SwiftUI
import SQLite

struct CreateNewProject: SwiftUI.View {
    
    @State var newProjectName: String = ""
    
    let workSpaceId: Int64
    let ProjectData: ProjectController
    let onDismiss: () -> Void
    let onSave: ((title: String, id: Int64)) -> Void
    
    var body: some SwiftUI.View {
        VStack(spacing: 20) {
            
            TextField(text: $newProjectName, prompt: Text("Project name: ")) {
                Text("new name")
            }.padding(20)
            
            Button("Create new project") {
                saveNewProject()
            }
            
        }.presentationDetents([.height(150)])
    }
    
    init(workSpaceId: Int64, connection: Connection, onDismiss: @escaping () -> Void, onSave: @escaping ((title: String, id: Int64)) -> Void) {
        self.workSpaceId = workSpaceId
        self.ProjectData = .init(connection: connection)
        self.onDismiss = onDismiss
        self.onSave = onSave
    }
    
    func saveNewProject() {
        guard !newProjectName.isEmpty else { return }
        let newId = ProjectData.getNewProjectId()
        ProjectData.addProject(projectName: newProjectName, projectWorkSpaceId: workSpaceId, newId: newId)
        onSave((title: newProjectName, id: newId))
        onDismiss()
    }
}
