//
//  APIClient.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

protocol APIClient {
    func get(_ url: URL, headers: [String: String]?) async throws -> Data
}

struct URLSessionAPIClient: APIClient, Sendable {
    func get(_ url: URL, headers: [String: String]?) async throws -> Data {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return data
    }
}
