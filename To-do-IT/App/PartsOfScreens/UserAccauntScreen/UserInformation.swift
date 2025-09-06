//
//  UserInformation.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 22.05.2025.
//

import SwiftUI

struct UserInformation: View {
    let information: (userName: String, userEmail: String, userPassword: String, userId: String)
    let onLogout: () -> Void
    var body: some View {
        VStack {
            HStack {
                VStack(spacing: 20) {
                    Group {
                        Text("User id: \(information.userId)")
                        Text("User name: \(information.userName)")
                        Text("User email: \(information.userEmail)")
                        Text("User password: \(information.userPassword)")
                    }
                    .padding(.leading, 30)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }.navigationTitle(information.userName)
                    .navigationBarTitleDisplayMode(.large)
            }
            Button("Logout") {
                onLogout()
            }
        }
    }
}
