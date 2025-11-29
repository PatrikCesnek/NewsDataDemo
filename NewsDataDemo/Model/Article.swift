//
//  Article.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

struct Article: Identifiable, Codable, Sendable, Equatable, Hashable {
    var id: String { link ?? uuid.uuidString }

    private var uuid = UUID()

    let title: String?
    let link: String?
    let description: String?
    let content: String?
    let pubDate: String?
    let image_url: String?
    let source_id: String?
    let creator: [String]?
}
