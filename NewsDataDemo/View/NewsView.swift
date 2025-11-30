//
//  NewsView.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import SwiftUI

struct NewsView: View {
    @Environment(\.container)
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
            List {
                ForEach(vm.articles, id: \.self) { article in
                    NavigationLink {
                        ArticleDetailView(
                            vm: ArticleDetailViewModel(
                                article: article
                            )
                        )
                    } label: {
                        ArticleRowView(article: article)
                    }

                }
            }
            .toolbar {
                Button("Logout") { container.auth.logout() }
            }
            .task { await vm.loadInitial() }
            .refreshable { await vm.loadInitial() }
            .navigationBarBackButtonHidden()
            .navigationTitle("News Feed")
        }
    }
}

#Preview {
    NewsView()
}
