//
//  NewsViewModel.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation
import Observation

@MainActor
@Observable
final class NewsViewModel {
    private let repo: NewsRepository
    private let auth: AuthStore

    var articles: [Article] = []
    var error: String?
    var isLoading = false
    var nextPage: Int? = 1

    init(repo: NewsRepository, auth: AuthStore) {
        self.repo = repo
        self.auth = auth
    }

    func loadInitial() async {
        guard auth.isLoggedIn else {
            print("Not logged in")
            return
        }
        await loadPage(1)
    }

    func loadPage(_ page: Int) async {
        guard !isLoading else { return }
        isLoading = true
        do {
            let (newArticles, next) = try await repo.fetchNews(page: page)
            if page == 1 {
                articles = newArticles
            } else {
                articles.append(contentsOf: newArticles)
            }
            nextPage = next
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }

    func loadMoreIfNeeded(current article: Article) async {
        guard let last = articles.last, last.id == article.id else { return }
        guard let next = nextPage else { return }
        await loadPage(next)
    }

    func loadNextPage() async {
        guard let next = nextPage else { return }
        await loadPage(next)
    }
}
