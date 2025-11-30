//
//  ArticleRowView.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import SwiftUI

struct ArticleRowView: View {
    private let article: Article

    init(article: Article) {
        self.article = article
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let imageURL = article.imageUrl,
               let url = URL(string: imageURL) {
                AsyncImage(url: url) { image in
                    image.resizable()
                         .scaledToFill()
                         .frame(width: 80, height: 80)
                         .clipped()
                         .cornerRadius(8)
                } placeholder: {
                    Color.gray
                        .frame(width: 80, height: 80)
                        .cornerRadius(8)
                        .opacity(0.3)
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(article.title ?? "Untitled")
                    .font(.headline)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    if let source = article.sourceId {
                        Text(source)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    if let date = article.pubDate {
                        Text(date)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                if let description = article.description {
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    ArticleRowView(
        article:
            Article(
                id: "987f047cc5f9d8b578b0f51283a192e5",
                title: "Example Article Title",
                link: "https://example.com",
                description: "This is a short description of the article that shows up in the list.",
                content: "Full article content here...",
                creator: ["John Doe"],
                pubDate: "2025-11-29",
                imageUrl: "https://via.placeholder.com/150",
                sourceId: "ExampleSource",
            )
    )
    .padding()
}
