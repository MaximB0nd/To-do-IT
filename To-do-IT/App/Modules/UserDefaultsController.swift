//
//  UserDefaultsController.swift
//  To-do-IT
//
//  Created by Максим Бондарев on 22.05.2025.
//

import Foundation

class UserDefaultsController {
    static let defaults = UserDefaults.standard
    private static var userKey = "UserNameTo-do-IT"
    
    public static func saveToUserDefaults(_ value: String) {
        self.defaults.set(value, forKey: userKey)
    }
    
    public static func getFromUserDefaults() -> String? {
        return self.defaults.string(forKey: userKey)
    }
    
    public static func removeFromUserDefaults() {
        self.defaults.removeObject(forKey: userKey)
    }
}
