//
//  WorkSpacePicker.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 27.05.2025.
//

import SwiftUI
import SQLite

struct WorkSpacePicker: SwiftUI.View {
    
    @SwiftUI.Binding var selectedWorkSpaceIndex: Int64?
    let onSave: () -> Void
    
    
    @State var workSpaces: [(title: String, id: Int64)]
    
    var body: some SwiftUI.View {
        VStack{
            if !workSpaces.isEmpty {
                
                Picker("Food", selection: $selectedWorkSpaceIndex) {
                    ForEach(workSpaces, id: \.id) { workspace in
                        Text(workspace.title)
                            .tag(workspace.id)
                    }
                }.pickerStyle(.inline)
                
            }
            else {
                Text("No workspaces found")
            }
            
            Button("Save"){
                onSave()
            }.buttonStyle(.borderedProminent)
            
        }.presentationDetents([.fraction(0.45)])
    }
    
    init(selectedWorkSpaceIndex: SwiftUI.Binding<Int64?>, onSave: @escaping () -> Void, connection: Connection) {
        self._selectedWorkSpaceIndex = selectedWorkSpaceIndex
        self.onSave = onSave
        workSpaces = WorkSpaceController(connection: connection).getAllWorkSpaces()
    }
    
    
}
