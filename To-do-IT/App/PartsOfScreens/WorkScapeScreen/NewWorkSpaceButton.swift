//
//  NewWorkSpaceButton.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI
import SQLite

struct NewWorkSpaceButton: SwiftUI.View {
    
    @SwiftUI.State var selectedNewWorkSpace = false
    @SwiftUI.Binding var workSpaces: [(title: String, id: Int64)]

    let connection: Connection
    
    var body: some SwiftUI.View {
        Button("Create new workspace") {
            selectedNewWorkSpace = true
        }.buttonStyle(.borderedProminent)
            .sheet(isPresented: $selectedNewWorkSpace) {
                    CreateNewWorkSpaceWindow(
                        connection: connection,
                        onSave: {value in workSpaces.append(value)},
                        onDismiss: {selectedNewWorkSpace = false})
            }
    }
}
