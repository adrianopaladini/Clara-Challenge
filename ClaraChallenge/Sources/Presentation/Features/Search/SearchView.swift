//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct SearchView: View {
    let viewModel: SearchViewModel
    let container: FeatureContainer

    var body: some View {
        @Bindable var viewModel = viewModel

        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            VStack(spacing: 0) {
                if viewModel.isLoading {
                    LoadingStateView(message: "Searching...")
                } else if let error = viewModel.error {
                    ErrorStateView(message: error) {
                        Task {
                            await viewModel.search(query: viewModel.searchText)
                        }
                    }
                } else if viewModel.artists.isEmpty && viewModel.hasSearched {
                    ContentUnavailableView(
                        "No Artists Found",
                        systemImage: "person.slash",
                        description: Text("No results for \"\(viewModel.searchText)\".\nTry a different search.")
                    )
                } else if viewModel.artists.isEmpty {
                    ContentUnavailableView(
                        "Search for Artists",
                        systemImage: "magnifyingglass.circle",
                        description: Text("Type an artist name above to explore their\ndiscography on Discogs.")
                    )
                } else {
                    artistList
                }
            }
        }
        .navigationTitle("Discogs Search")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $viewModel.searchText, prompt: "Search artists...")
    }

    // MARK: - Subviews
    private var artistList: some View {
        List {
            ForEach(viewModel.artists) { artist in
                NavigationLink {
                    ArtistDetailView(
                        viewModel: container.makeArtistDetailViewModel(
                            artistId: artist.id,
                            artistName: artist.name
                        ),
                        container: container
                    )
                } label: {
                    ArtistRowView(artist: artist)
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))
            }

            if viewModel.canLoadMore {
                HStack {
                    Spacer()
                    if viewModel.isLoadingMore {
                        ProgressView()
                            .padding(.vertical, 12)
                    } else {
                        Button("Load more") {
                            Task { await viewModel.loadNextPage() }
                        }
                        .padding(.vertical, 12)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
                .onAppear {
                    Task { await viewModel.loadNextPage() }
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}
