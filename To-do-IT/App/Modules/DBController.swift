//
//  DBController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 16.05.2025.
//

import SQLite
import Foundation

class DBController {
    
    internal enum Tables: String {
        case Users
        case WorkSpaces
        case Projects
        case Tasks
        case SubTasks
    }
    
    internal let connection: Connection
    private let path = "identifier.sqlite"
    
    internal let Users = Table(Tables.Users.rawValue)
    internal let userId = Expression<Int64>("id")
    internal let userName = Expression<String>("name")
    internal let userEmail = Expression<String>("email")
    internal let userPassword = Expression<String>("password")
    
    internal let WorkSpaces = Table(Tables.WorkSpaces.rawValue)
    internal let workSpaceId = Expression<Int64>("id")
    internal let workSpaceName = Expression<String>("name")
    internal let workSpaceUserId = Expression<Int64>("user_id")
    
    internal let Projects = Table(Tables.Projects.rawValue)
    internal let projectId = Expression<Int64>("id")
    internal let projectName = Expression<String>("name")
    internal let projectWorkSpaceId = Expression<Int64>("work_space_id")
    
    internal let Tasks = Table(Tables.Tasks.rawValue)
    internal let taskId = Expression<Int64>("id")
    internal let taskTitle = Expression<String>("title")
    internal let taskDescription = Expression<String>("description")
    internal let taskDate = Expression<Date>("date")
    internal let taskState = Expression<Bool>("state")
    internal let taskProjectId = Expression<Int64>("project_id")
    
    internal let SubTasks = Table(Tables.SubTasks.rawValue)
    internal let subTaskId = Expression<Int64>("id")
    internal let subTaskTitle = Expression<String>("title")
    internal let subTaskState = Expression<Bool>("state")
    internal let subTaskTaskId = Expression<Int64>("task_id")
    
    private static func copyDatabaseIfNeeded(sourcePath: String) -> Bool {
        let documents = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
        let destinationPath = documents + "/identifier.sqlite"
        let exists = FileManager.default.fileExists(atPath: destinationPath)
        guard !exists else { return false }
        do {
            try FileManager.default.copyItem(atPath: sourcePath, toPath: destinationPath)
            return true
        } catch {
            return false
        }
    }
    
    private func createUsersTable() {
        do {
            try connection.run(Users.create {table in
                table.column(userId, primaryKey: true)
                table.column(userName, unique: true)
                table.column(userEmail, unique: true)
                table.column(userPassword)
            })
        }
        catch {
            return
        }
    }
    
    private func createWorkSpacesTable() {
        do {
            try connection.run(WorkSpaces.create {table in
                table.column(workSpaceId, primaryKey: true)
                table.column(workSpaceName)
                table.column(workSpaceUserId, references: Users, userId)
            })
        }
        catch {
            return
        }
    }
    
    private func createProjectsTable() {
        do {
            try connection.run(Projects.create {table in
                table.column(projectId, primaryKey: true)
                table.column(projectName)
                table.column(projectWorkSpaceId, references: WorkSpaces, workSpaceId)
            })
        }
        catch {
            return
        }
    }
    
    private func createTasksTable() {
        do {
            try connection.run(Tasks.create { table in
                table.column(taskId, primaryKey: true)
                table.column(taskTitle)
                table.column(taskDescription)
                table.column(taskDate)
                table.column(taskState)
                table.column(taskProjectId, references: Projects, projectId)
                }
            )
        }
        catch {
            return
        }
    }
    
    private func createSubTasksTable() {
        do {
            try connection.run(SubTasks.create { table in
                table.column(subTaskId, primaryKey: true)
                table.column(subTaskTitle)
                table.column(subTaskState)
                table.column(subTaskTaskId, references: Tasks, taskId)
                }
            )
        }
        catch {
            return
        }
    }
    
    init? () {
        do {
            let path = NSSearchPathForDirectoriesInDomains(
                .applicationSupportDirectory, .userDomainMask, true
            ).first! + "/" + Bundle.main.bundleIdentifier!
            _ = DBController.copyDatabaseIfNeeded(sourcePath: self.path)
            
            try FileManager.default.createDirectory(
            atPath: path, withIntermediateDirectories: true, attributes: nil
            )

            let db = try Connection("\(path)/\(self.path)")
            self.connection = db
        }
        catch {
            return nil
        }
        createUsersTable()
        createWorkSpacesTable()
        createProjectsTable()
        createTasksTable()
        createSubTasksTable()
    }
    
    init (connection: Connection) {
        self.connection = connection
    }
}

