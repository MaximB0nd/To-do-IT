//
//  AuthFlow.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 16.05.2025.
//

import SwiftUI

enum AuthScreen: Hashable {
    case registration
}

struct AuthFlow: View {
    
    let UserData: UserDataController
    
    let onComplete: () -> Void
    
    var body: some View {
        NavigationStack{
            LogInScreen(UserData: UserData, onLogin: onComplete)
                .navigationDestination(for: AuthScreen.self) { flow in
                    switch flow {
                    case .registration:
                        RegistrationScreen(UserData: UserData, onRegister: onComplete)
                    }
                }
        }
       
    }
}
