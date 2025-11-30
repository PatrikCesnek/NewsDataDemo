//
//  NewsResponse.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

struct NewsResponse: Codable, Sendable {
    let status: String?
    let totalResults: Int?
    let results: [Article]?
    let nextPage: String?
}
