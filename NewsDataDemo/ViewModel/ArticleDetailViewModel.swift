//
//  ArticleDetailViewModel.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import Foundation

@Observable
final class ArticleDetailViewModel {
    let article: Article

    init(article: Article) {
        self.article = article
    }

    var title: String { article.title ?? "(Unknown)" }
    var description: String? { article.description }
    var link: String? { article.link }
    var pubDate: String? { article.pubDate }
}
