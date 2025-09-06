//
//  TextFieldsReg.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI

struct TextFieldsReg: View {
    
    @Binding var userName: String
    @Binding var email: String
    @Binding var password1: String
    @Binding var password2: String
    
    var body: some View {
        Group {
            TextField("UserName", text: $userName)
            TextField("Email", text: $email)
            SecureField("Password", text: $password1)
            SecureField("Repeat password", text: $password2)
            
            
        }.padding(20)
            .font(.system(size: 20))
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
    }
}
