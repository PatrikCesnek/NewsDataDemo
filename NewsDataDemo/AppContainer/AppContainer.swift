//
//  AppContainer.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation
import Observation

@MainActor
@Observable
final class AppContainer {
    static let shared = AppContainer()

    let auth: AuthStore
    let client: APIClient
    let repo: NewsRepository

    private init() {
        self.auth = AuthStore()
        self.client = URLSessionAPIClient()
        self.repo = NewsAPIRepository(client: client, authStore: auth)
    }
}
