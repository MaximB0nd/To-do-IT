//
//  ProjectController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 25.05.2025.
//

import Foundation
import SQLite

class ProjectController: DBController {
    
    typealias Project = (title: String, id: Int64)
    
    override init?() {
        super.init()
    }
    
    override init(connection: Connection) {
        super.init(connection: connection)
    }
    
    func getAllProjects(workSpaceId: Int64) -> [Project] {
        do {
            let projects = try connection.prepare(Projects).filter { try $0.get(projectWorkSpaceId) == workSpaceId }
            var allProjects: [Project] = []
            for project in projects {
                allProjects.append( (title: try project.get(projectName), id: try project.get(self.projectId)) )
            }
            return allProjects
        }
        catch {
            return []
        }
    }
    
    func addProject(projectName: String, projectWorkSpaceId: Int64, newId: Int64? = nil) {
        do {
            try connection.run(Projects.insert(self.projectId <- newId ?? getNewProjectId(), self.projectName <- projectName, self.projectWorkSpaceId <- projectWorkSpaceId))
        }
        catch {
            return
        }
    }
    
    func getNewProjectId() -> Int64 {
        do {
            return try (connection.prepare(Projects).map({try $0.get(projectId)}).max() ?? -1 ) + 1
        }
        catch {
            return 0
        }
    }
    
    func deleteProject(projectId: Int64) {
        do {
            let taskData = TaskController(connection: connection)
            for task in taskData.getAllTasks(projectId: projectId) {
                taskData.deleteTask(id: task.id)
            }
            try connection.run(Projects.filter(self.projectId == projectId).delete())
        }
        catch {
            return
        }
    }
    
    func checkUniqueProjectName(projectName: String, projectWorkSpaceId: Int64) -> Bool {
        do {
            return try connection.prepare(Projects).filter({try $0.get(self.projectName) == projectName &&  $0.get(self.projectWorkSpaceId) == projectWorkSpaceId}).count == 0
        }
        catch {
            return false
        }
    }
    
    func getProjectName(projectId: Int64) -> String {
        do {
            return try connection.prepare(self.Projects).first(where: {try $0.get(self.projectId) == projectId})!.get(self.projectName)
        }
        catch {
            return ""
        }
        
    }
}
