//
//  AllTasksList.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 28.05.2025.
//

import SwiftUI
import SQLite

struct AllTasksList: SwiftUI.View {
    @SwiftUI.Binding var selectedWorkSpaceId: Int64?
    @SwiftUI.Binding var workSpaces: [(title: String, id: Int64)]
    
    @SwiftUI.Binding var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]
    
    let connection: Connection
    
    @State private var task: Task<Void, Never>? = nil
    
    private var DataFetcher: AllTaskListRefresher?
    
    var body: some SwiftUI.View {
        VStack{
        
            List(tasks, id: \.id) { task in
                TaskItem(id: task.id, title: task.title, description: task.description, date: task.date, status: task.isDone, onTapCheckMark: onTapCheckMark, connection: connection)
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button("Delete") {
                            TaskController(connection: connection).deleteTask(id: task.id)
                            tasks.remove(at: tasks.firstIndex(where: {$0 == task})!)
                        }.tint(.red)
                    }
            }.scrollContentBackground(.hidden)
            
        }.onAppear {
            task = DataFetcher?.start()
        }.onDisappear() {
            task?.cancel()
        }
    }
    
    func onTapCheckMark(id: Int64, status: Bool) {
        TaskController(connection: connection).updateTask(id: id, isDone: status)
        SubTaskController(connection: TaskController(connection: connection).connection).updateAllSubTaskState(taskId: id, isDone: status)
    }
    
    init(tasks: SwiftUI.Binding<[(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]>, selectedWorkSpaceId: SwiftUI.Binding<Int64?>, workSpaces: SwiftUI.Binding<[(title: String, id: Int64)]>, connection: Connection) {
        self._selectedWorkSpaceId = selectedWorkSpaceId
        self._workSpaces = workSpaces
        self.connection = connection
        self._tasks = tasks
        self.DataFetcher = .init(selectedWorkSpaceId: $selectedWorkSpaceId, workSpaces: $workSpaces, tasks: $tasks, connection: connection)
    }
        
}

struct AllTaskListRefresher {
    @SwiftUI.Binding var selectedWorkSpaceId: Int64?
    @SwiftUI.Binding var workSpaces: [(title: String, id: Int64)]
    @SwiftUI.Binding var tasks: [(id: Int64, projectId: Int64, title: String, description: String, date: Date, isDone: Bool)]
    
    let connection: Connection
    
    func start() -> Task<Void, Never>{
        Task {
            let wotkSpaceData = WorkSpaceController(connection: connection)
            while true {
                if Task.isCancelled { return }
                try? await Task.sleep(for: .seconds(1))
                if selectedWorkSpaceId == nil {
                    selectedWorkSpaceId = workSpaces.first?.id
                }
                if selectedWorkSpaceId == nil { continue }
                let newTasks = wotkSpaceData.getAllWorkSpaceTask(workSpaceId: selectedWorkSpaceId!).sorted(by: {$0.date < $1.date})
                await MainActor.run {
                    tasks = newTasks
                }
            }
        }
    }
}

