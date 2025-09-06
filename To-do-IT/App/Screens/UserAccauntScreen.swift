//
//  UserAccauntScreen.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 22.05.2025.
//

import SwiftUI

struct UserAccauntScreen: SwiftUI.View {
    let UserData: UserDataController
    let information: (userName: String, userEmail: String, userPassword: String, userId: String)
    let onLogOut: () -> Void
    
    var body: some SwiftUI.View {
        
        UserInformation(information: information, onLogout: onLogOut)
         
    }
    
    init (UserData: UserDataController, onLogOut: @escaping () -> Void) {
        self.UserData = UserData
        self.onLogOut = onLogOut
        information =  UserData.getUserInformation(name: UserDefaultsController.getFromUserDefaults()!)
    }
}
