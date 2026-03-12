//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct ArtistDetailView: View {
    let viewModel: ArtistDetailViewModel
    let container: FeatureContainer

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            if viewModel.isLoading {
                LoadingStateView(message: "Loading artist...")
            } else if let error = viewModel.error {
                ErrorStateView(message: error) {
                    Task {
                        await viewModel.loadArtist()
                    }
                }
            } else if let artist = viewModel.artist {
                artistContent(artist)
            }
        }
        .navigationTitle(viewModel.artistName)
        .navigationBarTitleDisplayMode(.large)
        .task { await viewModel.loadArtistIfNeeded() }
    }

    // MARK: - Artist Content
    @ViewBuilder
    private func artistContent(_ artist: ArtistDetail) -> some View {
        ScrollView {
            VStack(spacing: 20) {
                ArtistHeader(artist: artist)

                AlbumsNavigationButton(artist: artist, container: container)

                if let profile = artist.profile {
                    ProfileSectionView(profile: profile)
                }

                if !artist.imageURLs.isEmpty {
                    GallerySectionView(imageURLs: artist.imageURLs)
                }

                if !artist.members.isEmpty {
                    MembersSectionView(members: artist.members)
                }

                if !artist.urls.isEmpty {
                    LinksSectionView(urls: artist.urls)
                }

                if !artist.namevariations.isEmpty {
                    NameVariationsSectionView(variations: artist.namevariations)
                }
            }
            .padding()
        }
    }
}
