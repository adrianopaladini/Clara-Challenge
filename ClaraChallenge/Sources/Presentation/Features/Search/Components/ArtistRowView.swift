//
// ArtistRowView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct ArtistRowView: View {
    let artist: ArtistSearchResult

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: artist.thumbnailURL ?? "")) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure, .empty:
                    Image(systemName: "person.fill")
                        .foregroundStyle(.secondary)
                        .font(.title2)
                @unknown default:
                    Color.clear
                }
            }
            .frame(width: 52, height: 52)
            .background(Color(.tertiarySystemFill))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 3) {
                Text(artist.name)
                    .font(.body)
                    .fontWeight(.medium)
                    .lineLimit(2)
                Text(artist.type.capitalized)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
