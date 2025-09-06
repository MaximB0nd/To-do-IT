//
//  WorkSpaceController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 24.05.2025.
//

import Foundation
import SQLite

class WorkSpaceController: DBController {
    
    typealias WorkSpace = (title: String, id: Int64)
    
    override init?() {
        super.init()
    }
    
    override init(connection: Connection) {
        super.init(connection: connection)
    }
    
    func getAllWorkSpaces() -> [WorkSpace] {
        do {
            let UserData = UserDataController(connection: connection)    
            let name = UserDefaultsController.getFromUserDefaults()!
            let userId = UserData.GetUserId(name: name)
            var allWorkSpaces: [WorkSpace] = []
            let query = try connection.prepare(WorkSpaces).filter({try $0.get(workSpaceUserId) == userId})
            for row in query {
                allWorkSpaces.append((title: try row.get(workSpaceName), id: try row.get(workSpaceId)))
            }
            return allWorkSpaces
        }
        catch {
            return []
        }
        
    }
    
    func addWorkSpace(name: String, newId: Int64? = nil) {
        do {
            let userId = Int64(UserDataController(connection: connection).GetUserId(name: UserDefaultsController.getFromUserDefaults()!))
            try connection.run(WorkSpaces.insert(workSpaceId <- newId ?? getNewWorkSpaceId(), workSpaceName <- name, workSpaceUserId <- userId))
        }
        catch {
            return
        }
    }
    
    func getNewWorkSpaceId() -> Int64 {
        do {
            return (try connection.prepare(WorkSpaces).map({try $0.get(workSpaceId)}).max() ?? -1) + 1
        }
        catch {
            return 0
        }
    }
    
    func checkUniqueWorkSpaceName(name: String) -> Bool {
        do {
            let userId = Int64(UserDataController(connection: connection).GetUserId(name: UserDefaultsController.getFromUserDefaults()!))
            let query = try connection.prepare(WorkSpaces).filter({try $0.get(workSpaceName) == name && $0.get(workSpaceUserId) == userId})
            return query.count == 0
        }
        catch {
            return false
        }
    }
    
    func deleteWorkSpace(id: Int64) {
        do {
            let projectData = ProjectController(connection: connection)
            let projects = projectData.getAllProjects(workSpaceId: id)
            for project in projects {
                projectData.deleteProject(projectId: project.id)
            }
            let workspace = WorkSpaces.filter(workSpaceId == id)
            try connection.run(workspace.delete())
        }
        catch {
            return
        }
    }
    
    func getAllWorkSpaceTask(workSpaceId: Int64) -> [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)] {
        let projectData = ProjectController(connection: connection)
        let taskData = TaskController(connection: connection)
        var allTasks = [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]()
        for project in projectData.getAllProjects(workSpaceId: workSpaceId) {
            let tasks = taskData.getAllTasks(projectId: project.id)
            for task in tasks {
                allTasks.append((id: task.id, projectId: project.id, title: task.title, description: task.description, date: task.date, isDone: task.isDone))
            }
        }
        return allTasks
    }
    
    func getAllTodayTasks(workSpaceId: Int64, date: Date) -> [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)] {
        let projectData = ProjectController(connection: connection)
        let taskData = TaskController(connection: connection)
        var allTasks = [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]()
        for project in projectData.getAllProjects(workSpaceId: workSpaceId) {
            let tasks = taskData.getAllTasks(projectId: project.id)
            for task in tasks {
                if Calendar.current.isDate(date, inSameDayAs: task.date) {
                    allTasks.append(task)
                }
            }
        }
        return allTasks
    }
    
    func getWorkSpaceName(workSpaceId: Int64) -> String {
        return self.getAllWorkSpaces().first(where: {$0.id == workSpaceId})!.title
    }
}
