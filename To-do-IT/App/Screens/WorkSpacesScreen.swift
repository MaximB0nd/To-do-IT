//
//  WorkSpacesScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 24.05.2025.
//

import SwiftUI
import SQLite

struct WorkSpacesScreen: SwiftUI.View {
    
    let WorkSpaceData: WorkSpaceController
    let UserData: UserDataController
    
    @SwiftUI.Binding var workSpaces: [(title: String, id: Int64)]
    @SwiftUI.Binding var selectedWorkSpace: Int64?
    
    var body: some SwiftUI.View {
        VStack(spacing: 20) {
            
            
                Text("WorkSpaces: ")
                    .font(.system(size: 40))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 20)
                
                NewWorkSpaceButton(workSpaces: $workSpaces, connection: UserData.connection)
                    .font(.system(size: 20))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 20)
            
            
            WorkSpaceList(workSpaces: $workSpaces, selectedWorkSpace: $selectedWorkSpace, WorkSpaceData: .init(connection: WorkSpaceData.connection))
            
        }
    }
    
    init(selectedWorkSpace: SwiftUI.Binding<Int64?>, workSpaces: SwiftUI.Binding<[(title: String, id: Int64)]>, connection: Connection){
        self._selectedWorkSpace = selectedWorkSpace
        self.WorkSpaceData = WorkSpaceController(connection: connection)
        self.UserData = UserDataController(connection: connection)
        self._workSpaces = workSpaces
    }
}

