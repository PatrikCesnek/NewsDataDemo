//
//  NewsRepository.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

protocol NewsRepository {
    func fetchNews(page: Int) async throws -> (articles: [Article], nextPage: Int?)
}

struct NewsAPIRepository: NewsRepository, Sendable {
    let client: APIClient
    let authStore: AuthStore
    private let baseURL = "https://newsdata.io/api/1/news"
    private let pageSize = 20

    func fetchNews(page: Int) async throws -> (articles: [Article], nextPage: Int?) {
        var comps = URLComponents(string: baseURL)!
        comps.queryItems = [
            .init(name: "language", value: "en"),
            .init(name: "page", value: String(page)),
            .init(name: "page_size", value: String(pageSize))
        ]
        let url = comps.url!

        let headers: [String: String]? = authStore.apiKey.map { ["X-ACCESS-KEY": $0] }

        let data = try await client.get(url, headers: headers)

        let response = try JSONDecoder().decode(NewsResponse.self, from: data)
        let articles = response.results ?? []

        let hasMore = articles.count >= pageSize
        return (articles, hasMore ? page + 1 : nil)
    }
}
