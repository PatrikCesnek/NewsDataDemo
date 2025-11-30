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
        guard let url = URL(string: baseURL) else {
            print("Wrong url")
            return([], nil)
        }

        let headers: [String: String] = ["X-ACCESS-KEY": authStore.apiKey]

        let data = try await client.get(url, headers: headers)

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let response = try decoder.decode(NewsResponse.self, from: data)
        let articles = response.results ?? []

        let next: Int? = {
            if let nextPageString = response.nextPage, let nextPageInt = Int(nextPageString) {
                return nextPageInt
            } else {
                return nil
            }
        }()

        return (articles, next)
    }
}
