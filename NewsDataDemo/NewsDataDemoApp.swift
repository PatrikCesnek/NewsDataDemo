//
//  NewsDataDemoApp.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 25/11/2025.
//

import SwiftUI

@main
struct NewsDataDemoApp: App {
    var body: some Scene {
        WindowGroup {
            NewsView()
                .environment(\.container, AppContainer.shared)
        }
    }
}
