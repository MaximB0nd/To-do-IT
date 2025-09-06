//
//  RegistrationScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 16.05.2025.
//

import SwiftUI

struct LogInScreen: View {
    let UserData: UserDataController
    
    @State var userName = ""
    @State var password = ""
    
    let onLogin: () -> Void
    
    var body: some View {
        VStack{
            Group {
                TextField("UserName", text: $userName)
                SecureField("Password", text: $password)
            }
                .padding(20)
                .font(.system(size: 20))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            
            Button("Log in") {
                if UserData.CheckAuthorization(name: userName, password: password) {
                    UserDefaultsController.saveToUserDefaults(userName)
                    onLogin()
                }
              
            }
                .buttonStyle(.borderedProminent)
            
            NavigationLink("Create account", value: AuthScreen.registration)
            
        }.navigationTitle(Text("Authorization"))
            .navigationBarTitleDisplayMode(.large)
    }
}
