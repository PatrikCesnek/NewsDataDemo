//
//  Article.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

struct Article: Identifiable, Codable, Sendable, Equatable, Hashable {
    let id: String
    let title: String?
    let link: String?
    let description: String?
    let content: String?
    let pubDate: String?
    let image_url: String?
    let source_id: String?
    let creator: [String]?

    init(
        id: String? = nil,
        title: String? = nil,
        link: String? = nil,
        description: String? = nil,
        content: String? = nil,
        pubDate: String? = nil,
        image_url: String? = nil,
        source_id: String? = nil,
        creator: [String]? = nil
    ) {
        self.link = link
        self.id = id ?? link ?? UUID().uuidString
        self.title = title
        self.description = description
        self.content = content
        self.pubDate = pubDate
        self.image_url = image_url
        self.source_id = source_id
        self.creator = creator
    }
}
