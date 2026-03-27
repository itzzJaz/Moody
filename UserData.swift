//
//  UserData.swift
//  Moody
//
//  Created by Jazlaan Jamsheer on 26/03/2026.
//

import Foundation

struct UserData{
    static let usernameKey = "username"
    static var username: String {
           get {
               return UserDefaults.standard.string(forKey: usernameKey) ?? ""
           }
           set {
               UserDefaults.standard.set(newValue, forKey: usernameKey)
           }
       }
}
