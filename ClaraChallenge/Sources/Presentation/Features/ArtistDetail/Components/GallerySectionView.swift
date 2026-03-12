//
// GallerySectionView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct GallerySectionView: View {
    let imageURLs: [String]
    @State private var selectedIndex: Int?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Photos")
                .font(.headline)
                .fontWeight(.semibold)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 10) {
                    ForEach(Array(imageURLs.enumerated()), id: \.offset) { index, urlString in
                        AsyncImage(url: URL(string: urlString)) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            case .empty:
                                ProgressView()
                            case .failure:
                                Image(systemName: "photo")
                                    .foregroundStyle(.secondary)
                            @unknown default:
                                Color.clear
                            }
                        }
                        .frame(width: 160, height: 160)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .onTapGesture {
                            selectedIndex = index
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.horizontal, -16)
        .fullScreenCover(item: $selectedIndex) { index in
            ImageFullscreenView(imageURLs: imageURLs, selectedIndex: index)
        }
    }
}

extension Int: @retroactive Identifiable {
    public var id: Int { self }
}
