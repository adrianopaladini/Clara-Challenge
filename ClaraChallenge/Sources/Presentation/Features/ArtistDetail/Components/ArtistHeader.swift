//
// ArtistHeader.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct ArtistHeader: View {
    let artist: ArtistDetail

    var body: some View {
        VStack(spacing: 12) {
            AsyncImage(url: URL(string: artist.imageURL ?? "")) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure, .empty:
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.tertiary)
                @unknown default:
                    Color.clear
                }
            }
            .frame(width: 140, height: 140)
            .background(Color(.tertiarySystemFill))
            .clipShape(Circle())
            .overlay(Circle().stroke(Color(.separator), lineWidth: 0.5))
            .shadow(radius: 4)

            Text(artist.name)
                .font(.title2)
                .fontWeight(.bold)

            if let realName = artist.realName {
                Text(realName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.top, 8)
    }
}
