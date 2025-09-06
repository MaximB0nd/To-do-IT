//
//  UserDataController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 21.05.2025.
//

import Foundation
import SQLite

class UserDataController: DBController {

    override init?() {
        super.init()
    }
    
    override init(connection: Connection){
        super.init(connection: connection)
    }
    
    public func CheckAuthorization(name: String, password: String) -> Bool {
        do {
            return try connection.prepare(Users).contains(where: {try $0.get(userName) == name && $0.get(userPassword) == password})
        }
        catch {
            return false
        }
    }
    
    public func RegistationNewUser(name: String, email: String, password: String) {
        do {
            let newId = getNewUserId()
            guard newId != -1 else {
                return
            }
            try connection.run(Users.insert(userId <- newId, userName <- name, userEmail <- email, userPassword <- password))
        }
        catch {
            return
        }
    }
    
    public func getNewUserId() -> Int64 {
        do {
            return (try connection.prepare(Users).map({try $0.get(userId)}).max() ?? -1) + 1
        }
        catch {
            return -1
        }
    }
    
    public func CheckUniqueValues(name: String, email: String) -> Bool {
        do {
            return !(try connection.prepare(Users).contains(where: {try $0.get(userName) == name || $0.get(userEmail) == email}))
        }
        catch {
            return false
        }
    }
    
    public func CheckExisteUser(name: String) -> Bool {
        do {
            return try connection.prepare(Users).contains(where: {try $0.get(userName) == name})
        }
        catch {
            return false
        }
    }
    
    public func GetUserId(name: String) -> Int {
        do {
            return Int(try connection.prepare(Users).filter({try $0.get(userName) == name})[0].get(userId))
        }
        catch {
            return -1
        }
    }
    
    public func getUserInformation(name: String) -> (userName: String, userEmail: String, userPassword: String, userId: String) {
        do {
            let row = try connection.prepare(Users).filter({try $0.get(userName) == name})[0]
            var userInfo = (userName: "", userEmail: "", userPassword: "", userId : "")
            userInfo.userName = try row.get(userName)
            userInfo.userEmail = try row.get(userEmail)
            userInfo.userPassword = try row.get(userPassword)
            userInfo.userId = String(try row.get(userId))
            return userInfo
        }
        catch {
            return (userName: "Error", userEmail: "Error", userPassword: "Error", userId: "Error")
        }
    }
}
