//
//  MainFlow.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 16.05.2025.
//

import SwiftUI

struct MainFlow: View {
    let UserData: UserDataController
    let WorkSpaceData: WorkSpaceController
    
    let onLogOut: () -> Void
    @State var selectedAccaunt = false
    @State var selectedWorkSpace: Int64?
    @State var workScapes: [(title: String, id: Int64)]
    
    var body: some View {
        NavigationStack() {
            TabView {
                TodayTasksScreen(selectedWorkSpaceId: $selectedWorkSpace, workSpaces: $workScapes, connection: UserData.connection)
                    .tabItem {
                        VStack {
                            Image(systemName: "checklist")
                            Text("Today tasks")
                        }
                    }
                AllTasksScreen(selectedWorkSpaceId: $selectedWorkSpace, workSpaces: $workScapes, connection: UserData.connection)
                    .tabItem {
                        VStack {
                            Image(systemName: "list.clipboard")
                            Text("All tasks")
                        }
                    }
                WorkSpacesScreen(selectedWorkSpace: $selectedWorkSpace,workSpaces: $workScapes ,connection: UserData.connection)
                    .tabItem {
                        VStack {
                            Image(systemName: "folder")
                            Text("WorkSpace")
                        }
                    }
            }.toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Image(systemName: "person.circle.fill")
                        .onTapGesture {
                            selectedAccaunt = true
                        }
                    }
                }
            .navigationDestination(isPresented: $selectedAccaunt) {
                UserAccauntScreen(UserData: UserData, onLogOut: onLogOut)
            }
        }
    }
    
    init(UserData: UserDataController, onLogOut: @escaping () -> Void) {
        self.UserData = UserData
        self.onLogOut = onLogOut
        self.WorkSpaceData = WorkSpaceController(connection: UserData.connection)
        self.workScapes = WorkSpaceData.getAllWorkSpaces()
    }
}
