//
//  DateChoosing.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 28.05.2025.
//

import SwiftUI

struct DateChoosing: View {
    
    @Binding var date: Date
    
    var body: some View {
        HStack{
            Text("Date: ")
            DatePicker("Date", selection: $date).frame(width: 150, height: 50)
        }
        
    }
}
