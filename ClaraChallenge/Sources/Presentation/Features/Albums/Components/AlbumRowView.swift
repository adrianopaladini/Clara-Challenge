//
// AlbumRowView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct AlbumRowView: View {
    let album: Album

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            AsyncImage(url: URL(string: album.thumbnailURL ?? "")) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure, .empty:
                    Image(systemName: "music.note")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                @unknown default:
                    Color.clear
                }
            }
            .frame(width: 56, height: 56)
            .background(Color(.tertiarySystemFill))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(album.title)
                    .font(.body)
                    .fontWeight(.medium)
                    .lineLimit(2)
                if let artist = album.artist {
                    Text(artist)
                        .font(.subheadline)
                        .lineLimit(2)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 6) {
                    if let year = album.year {
                        HStack(spacing: 4) {
                            Image(systemName: "calendar")
                            Text(String(year))
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                    if let genre = album.genre?.first ?? album.style?.first {
                        Text("•")
                            .foregroundStyle(.tertiary)
                        Text(genre)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    if let country = album.country {
                        Text("•")
                            .foregroundStyle(.tertiary)
                        Text(country)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }

                if let label = album.label?.first {
                    Text(label)
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }

                if let formats = album.format, !formats.isEmpty {
                    FlowLayout(spacing: 6) {
                        ForEach(formats, id: \.self) { format in
                            Text(format)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background(Color(.tertiarySystemFill))
                                .clipShape(Capsule())
                        }
                    }
                    .padding(.top, 24)
                }
            }
        }
        .padding(.vertical, 4)
    }
}
