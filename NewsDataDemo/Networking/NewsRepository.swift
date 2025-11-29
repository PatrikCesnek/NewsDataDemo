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
