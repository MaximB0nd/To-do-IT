//
//  SubTask.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI

struct SubTask: View {
    
    let id: Int64
    let title: String
    @State var status: Bool
    let onTapCheckMark: (Int64, Bool) -> Void
    
    var body: some View {
        HStack {
            Image(systemName: status ? "checkmark.circle.fill" : "circle")
                .onTapGesture {
                    status = !status
                    onTapCheckMark(id, status)
                }
            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                    .strikethrough(status)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("SubTaskColor"))
        .clipShape(.buttonBorder)
    }
}

