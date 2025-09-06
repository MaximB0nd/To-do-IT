//
//  CreateNewWorkSpace.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 24.05.2025.
//

import SwiftUI
import SQLite

struct CreateNewWorkSpaceWindow: SwiftUI.View {
    
    @State var newWorkSpaceName: String = ""
    
    let WorkSpaceData: WorkSpaceController
    let Userdata: UserDataController
    let onDismiss: () -> Void
    let onSave: ((title: String, id: Int64)) -> Void
    
    var body: some SwiftUI.View {
        VStack (spacing: 30) {
            
            TextField(text: $newWorkSpaceName, prompt: Text("WorkSpace name:")) {
                Text("new name")
            }.padding(20)
            
            Button ("Create new workspace"){
                saveNewWorkSpace()
            }
            
        }.presentationDetents([.height(150)])
    }
    
    init (connection: Connection, onSave: @escaping ((title: String, id: Int64)) -> Void, onDismiss: @escaping () -> Void) {
        self.WorkSpaceData = .init(connection: connection)
        self.Userdata = .init(connection: connection)
        self.onDismiss = onDismiss
        self.onSave = onSave
    }

    func saveNewWorkSpace() {
        guard !newWorkSpaceName.isEmpty else { return }
        let newId = WorkSpaceData.getNewWorkSpaceId()
        WorkSpaceData.addWorkSpace(name: newWorkSpaceName, newId: newId)
        onSave((title: newWorkSpaceName, id: newId))
        onDismiss()
    }
}
