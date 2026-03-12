//
// ImageFullscreenView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct ImageFullscreenView: View {
    let imageURLs: [String]
    let selectedIndex: Int
    @Environment(\.dismiss) private var dismiss
    @State private var currentIndex: Int

    init(imageURLs: [String], selectedIndex: Int) {
        self.imageURLs = imageURLs
        self.selectedIndex = selectedIndex
        self._currentIndex = State(initialValue: selectedIndex)
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color.black.ignoresSafeArea()

            TabView(selection: $currentIndex) {
                ForEach(Array(imageURLs.enumerated()), id: \.offset) { index, urlString in
                    AsyncImage(url: URL(string: urlString)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        case .empty:
                            ProgressView()
                                .tint(.white)
                        case .failure:
                            Image(systemName: "photo")
                                .foregroundStyle(.white)
                        @unknown default:
                            Color.clear
                        }
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.white, .black.opacity(0.6))
                    .padding()
            }
        }
    }
}
