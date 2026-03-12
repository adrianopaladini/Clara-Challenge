//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct AlbumsView: View {
    var viewModel: AlbumsViewModel
    @State private var showingFilters = false

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            if viewModel.isLoading {
                LoadingStateView(message: "Loading releases...")
            } else if let error = viewModel.error {
                ErrorStateView(message: error) {
                    Task { await viewModel.loadReleases() }
                }
            } else if viewModel.filteredAlbums.isEmpty && viewModel.allAlbums.isEmpty {
                ContentUnavailableView(
                    "No Releases Found",
                    systemImage: "music.note.list"
                )
            } else if viewModel.filteredAlbums.isEmpty {
                EmptyFilterResultsView {
                    viewModel.clearFilters()
                }
            } else {
                albumsList
            }
        }
        .navigationTitle("Discography")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                filterButton
            }
        }
        .sheet(isPresented: $showingFilters) {
            FilterSheetView(viewModel: viewModel)
        }
        .task { await viewModel.loadReleases() }
    }

    // MARK: - Subviews
    private var albumsList: some View {
        List {
            if !viewModel.filter.isEmpty {
                activeFiltersBar
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
            }

            ForEach(viewModel.filteredAlbums) { album in
                AlbumRowView(album: album)
                    .listRowBackground(Color(.secondarySystemGroupedBackground))
                    .alignmentGuide(.listRowSeparatorLeading) { _ in 56 }
            }

            if viewModel.canLoadMore {
                HStack {
                    Spacer()
                    if viewModel.isLoadingMore {
                        ProgressView()
                    } else {
                        Text("Load more")
                            .foregroundStyle(.accent)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
                .padding(.vertical, 8)
                .onAppear {
                    Task { await viewModel.loadNextPage() }
                }
            }
        }
        .listStyle(.insetGrouped)
    }

    private var filterButton: some View {
        Button {
            showingFilters = true
        } label: {
            HStack(spacing: 4) {
                Image(systemName: viewModel.filter.isEmpty
                      ? "line.3.horizontal.decrease.circle"
                      : "line.3.horizontal.decrease.circle.fill"
                )
                if !viewModel.filter.isEmpty {
                    Text("Filtered")
                        .font(.caption)
                        .fontWeight(.medium)
                }
            }
        }
    }

    private var activeFiltersBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                if let year = viewModel.filter.year {
                    FilterChip(label: "\(year)") {
                        viewModel.filter.year = nil
                    }
                }
                if let genre = viewModel.filter.genre {
                    FilterChip(label: genre) {
                        viewModel.filter.genre = nil
                    }
                }
                if let label = viewModel.filter.label {
                    FilterChip(label: label) {
                        viewModel.filter.label = nil
                    }
                }
                Button("Clear all") {
                    viewModel.clearFilters()
                }
                .font(.caption)
                .foregroundStyle(.red)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
}
