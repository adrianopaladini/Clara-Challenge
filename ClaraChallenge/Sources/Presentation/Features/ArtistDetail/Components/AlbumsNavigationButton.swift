//
// AlbumsNavigationButton.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct AlbumsNavigationButton: View {
    let artist: ArtistDetail
    let container: FeatureContainer

    var body: some View {
        NavigationLink {
            AlbumsView(
                viewModel: container.makeAlbumListViewModel(
                    artistId: artist.id,
                    artistName: artist.name
                )
            )
        } label: {
            HStack {
                Image(systemName: "square.stack")
                Text("View Discography")
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}
