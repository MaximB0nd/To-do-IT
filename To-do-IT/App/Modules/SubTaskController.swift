//
//  SubTaskController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import Foundation
import SQLite

class SubTaskController: DBController {
    
    typealias SubTask = (title: String, isDone: Bool, id: Int64)
    
    override init?() {
        super.init()
    }
    
    override init(connection: Connection) {
        super.init(connection: connection)
    }
    
    func getAllSubTasks(for taskId: Int64) -> [SubTask] {
        do {
            let subTasks = try connection.prepare(SubTasks.filter(self.subTaskTaskId == taskId))
            var allSubTasks: [SubTask] = []
            for subTask in subTasks {
                allSubTasks.append((title: try subTask.get(self.subTaskTitle),
                                    isDone: try subTask.get(self.subTaskState), id: try subTask.get(self.subTaskId)))
            }
            return allSubTasks
        }
        catch {
            return []
        }
    }
    
    func addSubTask(subTaskId: Int64, title: String, isDone: Bool, taskId: Int64) {
        do {
            try connection.run(SubTasks.insert(self.subTaskId <- subTaskId,
                                               self.subTaskTitle <- title,
                                               self.subTaskState <- isDone,
                                               self.subTaskTaskId <- taskId))
        }
        catch {
            return
        }
    }
    
    func deleteSubTask(id: Int64) {
        do {
            try connection.run(self.SubTasks.filter(self.subTaskId == id).delete())
        }
        catch {
            return
        }
    }
    
    func getNewSubTaskId() -> Int64 {
        do {
            return (try connection.prepare(SubTasks).map({try $0.get(self.subTaskId)}).max() ?? -1) + 1
        }
        catch {
            return -1
        }
    }
    
    func updateSubTask(id: Int64, isDone: Bool) {
        do {
            try connection.run(SubTasks.filter(subTaskId == id).update(self.subTaskState <- isDone))
        }
        catch {
            return
        }
    }
    
    func updateAllSubTaskState(taskId: Int64, isDone: Bool) {
        do {
            try connection.run(SubTasks.filter(subTaskTaskId == taskId).update(self.subTaskState <- isDone))
        }
        catch {
            return
        }
    }
}
