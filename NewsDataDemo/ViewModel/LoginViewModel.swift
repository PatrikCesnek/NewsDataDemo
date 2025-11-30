//
//  LoginViewModel.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 30/11/2025.
//

import Foundation
import Observation

@Observable
@MainActor
final class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var apiKeyInput: String = ""
    var loginError: String?

    private let authStore: AuthStore

    init(authStore: AuthStore) {
        self.authStore = authStore
    }

    func login() -> Bool {
        loginError = nil

        let success = authStore.login(
            email: email,
            password: password,
        )

        if !success {
            loginError = "Invalid email or password"
        }

        return success
    }

    func skip() {
        authStore.skip()
        loginError = "You need to log in to see the articles"
    }
}

