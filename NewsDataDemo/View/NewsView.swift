//
//  NewsView.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import SwiftUI

struct NewsView: View {
    @Environment(AppContainer.self)
    private var container

    @State var vm: NewsViewModel

    init() {
        _vm = State(
            initialValue: NewsViewModel(
                repo: AppContainer.shared.repo,
                auth: AppContainer.shared.auth
            )
        )
    }

    var body: some View {
        NavigationStack {
            if container.auth.isLoggedIn {
                List(vm.articles) { article in
                    NavigationLink(value: article) {
                        Text(article.content ?? "Article")
                            .onAppear {
                                Task { await vm.loadMoreIfNeeded(current: article) }
                            }
                    }
                }
                .navigationDestination(for: Article.self) { article in
                    ArticleDetailView(
                        vm: ArticleDetailViewModel(
                            article: article
                        )
                    )
                }
                .toolbar {
                    Button("Logout") { container.auth.logout() }
                }
                .task { await vm.loadInitial() }
                .refreshable { await vm.loadInitial() }
            } else {
                VStack(spacing: 16) {
                    Text("You must sign in to see the news.")
                    NavigationLink("Go to Login") {
                        Text("Login")
                    }
                }
            }
        }
    }
}

#Preview {
    NewsView()
}
