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
    private let apiKeyKey = "apiKey" //TODO: - get actual API key
    var apiKey: String?
    var isLoggedIn: Bool = false

    init() {
        apiKey = UserDefaults.standard.string(forKey: apiKeyKey)
        isLoggedIn = (apiKey != nil)
    }

    func login(email: String, password: String, apiKey: String?) -> Bool {
        guard email == "elonga@elonga.com",
              password == "ElongaTheBest" else {
            return false
        }
        if let key = apiKey, !key.isEmpty {
            self.apiKey = key
            UserDefaults.standard.set(key, forKey: apiKeyKey)
        }
        isLoggedIn = true
        return true
    }

    func skip() {
        isLoggedIn = false
        apiKey = nil
        UserDefaults.standard.removeObject(forKey: apiKeyKey)
    }

    func logout() {
        isLoggedIn = false
        apiKey = nil
        UserDefaults.standard.removeObject(forKey: apiKeyKey)
    }
}

