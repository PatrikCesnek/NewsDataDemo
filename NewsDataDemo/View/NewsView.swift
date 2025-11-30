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

    @Environment(\.dismiss)
    private var dismiss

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

                if let _ = vm.nextPage {
                    HStack {
                        Spacer()
                        if vm.isLoading {
                            ProgressView()
                        } else {
                            Button("Load More") {
                                Task {
                                    await vm.loadNextPage()
                                }
                            }
                        }
                        Spacer()
                    }
                }
            }
            .toolbar {
                Button("Logout") {
                    container.auth.logout()
                    dismiss()
                }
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
