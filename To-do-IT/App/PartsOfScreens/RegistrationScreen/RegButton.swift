//
//  RegButton.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 26.05.2025.
//

import SwiftUI

struct RegButton: View {
    
    @State var error = ""
    
    @Binding var userName: String
    @Binding var email: String
    @Binding var password1: String
    @Binding var password2: String
    
    let UserData: UserDataController
    let onRegister: () -> Void

    var body: some View {
        
        Text(error).foregroundStyle(.red)
            .padding(20)
        
        Button("Create account") {
            guard userName != "", email != "", password1 != "", password1 == password2 else {
                error = "All fields must be filled"
                return
            }
            guard NSPredicate(format: "SELF MATCHES %@", "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}").evaluate(with: email) else {
                error = "Email is not valid"
                return
            }
            guard UserData.CheckUniqueValues(name: userName, email: email) else {
                error = "User with this name or email already exist"
                return
            }
            error = ""
            UserData.RegistationNewUser(name: userName, email: email, password: password1)
            UserDefaultsController.saveToUserDefaults(userName)
            onRegister()
        }.buttonStyle(.borderedProminent)

    }
}
