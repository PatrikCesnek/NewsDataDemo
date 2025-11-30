//
//  AuthStore.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation
import Observation

@Observable
final class AuthStore {
    var apiKey: String
    var isLoggedIn: Bool = false

    init() {
        self.apiKey = Secrets.newsDataAPIKey
    }

    func login(email: String, password: String) -> Bool {
        guard email == "elonga@elonga.com",
              password == "ElongaTheBest" else {
            return false
        }
        self.isLoggedIn = true
        return true
    }

    func skip() {
        isLoggedIn = false
    }

    func logout() {
        isLoggedIn = false
    }
}
