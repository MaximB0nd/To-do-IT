//
//  TapBarTodayTasks.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 27.05.2025.
//

import SwiftUI
import SQLite

struct TapBarTodayTasks: SwiftUI.View {
    
    @SwiftUI.Binding var selectedWorkSpaceId: Int64?
    let WorkSpaceData: WorkSpaceController
    
    @State var isPresented: Bool = false
    
    var body: some SwiftUI.View {
        NavigationStack {}
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Select WorkSpace") {
                        isPresented = true
                    }.buttonStyle(.borderedProminent)
                }
                
                ToolbarItem(placement: .principal) {
                    Text("Now WorkSpace - \(WorkSpaceData.getAllWorkSpaces().first(where: {$0.id == selectedWorkSpaceId})?.title ?? WorkSpaceData.getAllWorkSpaces().first?.title ?? "")")
                        .font(.system(size: 20))
                }
                
                
            }.sheet(isPresented: $isPresented) {
                WorkSpacePicker(selectedWorkSpaceIndex: $selectedWorkSpaceId, onSave: {isPresented = false}, connection: WorkSpaceData.connection)
            }
    }
}
