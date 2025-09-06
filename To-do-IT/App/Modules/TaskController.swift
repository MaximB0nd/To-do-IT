//
//  TaskController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 24.05.2025.
//

import Foundation
import SQLite

class TaskController: DBController{
    
    typealias Task = (id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)
    
    override init?() {
        super.init()
    }
    
    override init (connection: Connection) {
        super.init(connection: connection)
    }
    
    func addTask(task: Task) {
        do {
            try connection.run(Tasks.insert(taskProjectId <- task.projectId, taskTitle <- task.title, taskDescription <- task.description, taskDate <- task.date, taskState <- task.isDone))
        }
        catch {
            return 
        }
    }
    
    func getAllTasks(projectId: Int64) -> [Task] {
        do {
            let tasks = try connection.prepare(Tasks.filter(taskProjectId == projectId))
            var allTasks = [Task]()
            for task in tasks {
                allTasks.append((id: task[taskId], projectId: task[taskProjectId], title: task[taskTitle], description: task[taskDescription], date: task[taskDate], isDone: task[taskState]))
            }
            return allTasks
        }
        catch {
            return []
        }
    }
    
    func getNewTaskId() -> Int64 {
        do {
            return (try connection.prepare(Tasks).map { $0[taskId] }.max() ?? -1 ) + 1
        }
        catch {
            return 0
        }
    }
    
    func deleteTask(id: Int64)  {
        do {
            let subTaskData = SubTaskController(connection: connection)
            for subTask in subTaskData.getAllSubTasks(for: id) {
                subTaskData.deleteSubTask(id: subTask.id)
            }
            try connection.run(Tasks.filter(taskId == id).delete())
        }
        catch {
            return
        }
    }
    
    func deleteAllTasks(projectId: Int64) throws {
        do {
            try connection.run(Tasks.filter(taskProjectId == projectId).delete())
        }
        catch {
            return
        }
    }
    
    func updateTask(id: Int64, isDone: Bool) {
        do {
            try connection.run(Tasks.filter(taskId == id).update(taskState <- isDone))
        }
        catch {
            return 
        }
    }
    
    func getAllDayTasks(for date: Date, projectId: Int64) -> [Task] {
        do {
            let tasks = try connection.prepare(Tasks).filter({try $0.get(taskProjectId) == projectId && Calendar.current.isDate($0.get(taskDate), inSameDayAs: date)})

            var allTasks: [Task] = []
            for task in tasks {
                allTasks.append((id: try task.get(taskId), projectId: try task.get(taskProjectId), title: try task.get(taskTitle), description: try task.get(taskDescription), date: try task.get(taskDate), isDone: try task.get(taskState)))
            }
            return allTasks
        }
        catch {
            return []
        }
    }
    
    func getTaskName(id: Int64) -> String {
        do {
            return try connection.prepare(Tasks).first(where: {try $0.get(taskId) == id})!.get(taskTitle)
        }
        catch {
            return ""
        }
    }
    
    func getDoneTasks(projectId: Int64) -> [Task]{
        return self.getAllTasks(projectId: projectId).filter({$0.isDone})
    }
    
    func getUndoneTasks(projectId: Int64) -> [Task]{
        return self.getAllTasks(projectId: projectId).filter({$0.isDone == false})
    }
    
    func getDescription(id: Int64) -> String {
        do {
            return try connection.prepare(Tasks).first(where: {try $0.get(taskId) == id})!.get(taskDescription)
        }
        catch {
            return ""
        }
    }
}
