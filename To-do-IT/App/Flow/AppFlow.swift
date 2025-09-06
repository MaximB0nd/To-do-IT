//
//  AppFlow.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 16.05.2025.
//

import SwiftUI

enum AppScene: Hashable {
    case main
    case auth
}

struct AppFlow: View {
    @State var nowScreen: AppScene
    
    let UserData: UserDataController
    
    var body: some View {
        switch nowScreen {
        case .main:
            MainFlow(UserData: UserData, onLogOut: {
                UserDefaultsController.removeFromUserDefaults()
                nowScreen = .auth
            })
        case .auth:
            AuthFlow(UserData: UserData, onComplete: {nowScreen = .main})
        }
    }
        
    init() {
        var a = UserDataController()
        while a == nil {
            a = UserDataController()
        }
        self.UserData = a!
        guard let userName = UserDefaultsController.getFromUserDefaults() else {
            nowScreen = .auth
            return
        }
        do {
            nowScreen = try UserData.CheckExisteUser(name: userName) ? .main : .auth
        }
        catch {
            nowScreen = .auth
        }
    }
}

#Preview {
    AppFlow()
}
