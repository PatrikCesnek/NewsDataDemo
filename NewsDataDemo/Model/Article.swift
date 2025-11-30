//
//  Article.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

struct Article: Identifiable, Codable, Hashable {
    let id: String?
    let title: String?
    let link: String?
    let description: String?
    let content: String?
    let creator: [String]?
    let pubDate: String?
    let imageUrl: String?
    let sourceId: String?

    enum CodingKeys: String, CodingKey {
        case id = "article_id"
        case title, link, description, content, creator, pubDate
        case imageUrl = "image_url"
        case sourceId = "source_id"
    }
}
