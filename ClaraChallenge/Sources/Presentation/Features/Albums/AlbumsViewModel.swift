//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

@MainActor
@Observable
final class AlbumsViewModel {
    // MARK: - Published State
    var allAlbums: [Album] = []
    var filteredAlbums: [Album] = []
    var filter: AlbumFilter = AlbumFilter() {
        didSet {
            applyFilter(filter)
        }
    }
    var isLoading: Bool = false
    var isLoadingMore: Bool = false
    var error: String?

    // MARK: - Filter Options
    var availableYears: [Int] = []
    var availableGenres: [String] = []
    var availableLabels: [String] = []

    // MARK: - Pagination
    private var currentPage: Int = 1
    private var totalPages: Int = 0
    var canLoadMore: Bool { currentPage < totalPages }

    // MARK: - Properties
    let artistId: Int
    let artistName: String

    // MARK: - Dependencies
    private let getReleasesUseCase: GetAlbumsUseCase

    init(artistId: Int, artistName: String, getReleasesUseCase: GetAlbumsUseCase) {
        self.artistId = artistId
        self.artistName = artistName
        self.getReleasesUseCase = getReleasesUseCase
    }

    // MARK: - Public Methods
    func loadReleases() async {
        isLoading = true
        error = nil
        currentPage = 1
        allAlbums = []

        do {
            let result = try await getReleasesUseCase.execute(artistId: artistId, page: 1)
            allAlbums = result.items
            currentPage = result.currentPage
            totalPages = result.totalPages
            buildFilterOptions()
            applyFilter(filter)
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }

    func loadNextPage() async {
        guard canLoadMore, !isLoadingMore else { return }
        defer {
            isLoadingMore = false
        }
        isLoadingMore = true
        let nextPage = currentPage + 1

        do {
            let result = try await getReleasesUseCase.execute(artistId: artistId, page: nextPage)
            allAlbums.append(contentsOf: result.items)
            currentPage = result.currentPage
            totalPages = result.totalPages
            buildFilterOptions()
            applyFilter(filter)
        } catch {
            self.error = error.localizedDescription
        }
    }

    func clearFilters() {
        filter = AlbumFilter()
    }

    // MARK: - Private Helpers
    private func applyFilter(_ filter: AlbumFilter) {
        var result = allAlbums

        if let year = filter.year {
            result = result.filter { $0.year == year }
        }
        if let genre = filter.genre {
            result = result.filter {
                $0.genre?.contains(genre) == true ||
                $0.style?.contains(genre) == true
            }
        }
        if let label = filter.label {
            result = result.filter {
                $0.label?.contains(label) == true
            }
        }

        // Sort newest to oldest
        filteredAlbums = result.sorted {
            let year1 = $0.year ?? 0
            let year2 = $1.year ?? 0
            return year1 > year2
        }
    }

    private func buildFilterOptions() {
        availableYears = Array(
            Set(allAlbums.compactMap { $0.year })
        ).sorted(by: >)

        availableGenres = Array(
            Set(allAlbums.flatMap { $0.genre ?? [] })
        ).sorted()

        availableLabels = Array(
            Set(allAlbums.flatMap { $0.label ?? [] })
        ).sorted()
    }
}
