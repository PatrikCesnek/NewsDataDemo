//
//  ArticleDetailView.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 29/11/2025.
//

import SwiftUI

struct ArticleDetailView: View {
    var vm: ArticleDetailViewModel

    @State
    private var showShare = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(vm.title)
                .font(.title2)
                .bold()
            if let pub = vm.pubDate {
                Text(pub)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            if let desc = vm.description {
                ScrollView {
                    Text(desc)
                        .padding(.top, 6)
                }
            }
            Spacer()
            HStack {
                if let link = vm.link, let url = URL(string: link) {
                    Link("Open in Browser", destination: url)
                }
                Spacer()
                if let link = vm.link, let url = URL(string: link) {
                    Button(action: {
                        showShare = true
                    }) {
                        Label("Share", systemImage: "square.and.arrow.up")
                    }
                    .sheet(isPresented: $showShare) {
                        ActivityView(activityItems: [url])
                    }
                }
            }
        }
        .padding()
    }
}

struct ActivityView: UIViewControllerRepresentable {
    let activityItems: [Any]
    let applicationActivities: [UIActivity]? = nil

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    let article = Article(
        id: "randomString",
        title: "Sample Article Title",
        link: "https://example.com/article",
        description: "This is a sample article description for preview.",
        content: "Sample content.",
        creator: ["Author Name"],
        pubDate: "2025-11-29",
        imageUrl: nil,
        sourceId: "example",
    )
    let vm = ArticleDetailViewModel(article: article)
    ArticleDetailView(vm: vm)
}
