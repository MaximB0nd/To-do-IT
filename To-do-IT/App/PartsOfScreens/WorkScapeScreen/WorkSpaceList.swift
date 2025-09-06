//
//  WorkSpaceList.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 24.05.2025.
//

import SwiftUI

struct WorkSpaceList: View {
    @Binding var workSpaces: [(title: String, id: Int64)]
    @Binding var selectedWorkSpace: Int64?
    
    let WorkSpaceData: WorkSpaceController
    
    @State var selectedWorkSpaceId: Int64?
    
    var body: some View {
    
        List(workSpaces, id: \.id) { workSpacesInfo in
            WorkSpace(title: workSpacesInfo.title, id: workSpacesInfo.id, connection: WorkSpaceData.connection)
                .onTapGesture {
                    selectedWorkSpaceId = workSpacesInfo.id
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    
                    Button("Delete") {
                        let a = selectedWorkSpaceId
                        selectedWorkSpaceId = nil
                        workSpaces.remove(at: workSpaces.firstIndex(where: {$0.id == workSpacesInfo.id})!)
                        selectedWorkSpaceId = a
                        WorkSpaceData.deleteWorkSpace(id: workSpacesInfo.id)
                        if workSpacesInfo.id == selectedWorkSpace {
                            selectedWorkSpace = nil
                        }
                    }.tint(.red)
                    
                }
        }.scrollContentBackground(.hidden)
        .navigationDestination(item: $selectedWorkSpaceId) { id in
            ProjectsScreen(workSpaceId: id, connection: WorkSpaceData.connection)
        }
    }
}
