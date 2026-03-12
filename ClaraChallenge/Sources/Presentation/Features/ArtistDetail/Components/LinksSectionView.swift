//
// LinksSectionView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct LinksSectionView: View {
    let urls: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Links")
                .font(.headline)
                .fontWeight(.semibold)
                .padding(.horizontal)

            ForEach(urls, id: \.self) { urlString in
                if let url = URL(string: urlString) {
                    Link(destination: url) {
                        HStack(spacing: 8) {
                            Image(systemName: "globe")
                                .foregroundStyle(.accent)
                            Text(url.host() ?? urlString)
                                .font(.subheadline)
                                .foregroundStyle(.accent)
                                .lineLimit(1)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.horizontal, 10)

                    if urlString != urls.last {
                        Divider()
                            .padding(.horizontal, 10)
                    }
                }
            }
        }
        .padding(.vertical)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
