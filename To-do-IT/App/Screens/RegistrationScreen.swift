//
//  RegistrationScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 16.05.2025.
//

import SwiftUI

struct RegistrationScreen: View {
    
    let UserData: UserDataController
    
    @State var userName = ""
    @State var email = ""
    @State var password1 = ""
    @State var password2 = ""
    
    let onRegister: () -> Void

    var body: some View {
        
        VStack{
            
            TextFieldsReg(userName: $userName, email: $email, password1: $password1, password2: $password2)
            
            RegButton(userName: $userName, email: $email, password1: $password1, password2: $password2, UserData: .init(connection: UserData.connection), onRegister: onRegister)
            
        }.navigationTitle(Text("Registration"))
            .navigationBarTitleDisplayMode(.large)
    }
}
