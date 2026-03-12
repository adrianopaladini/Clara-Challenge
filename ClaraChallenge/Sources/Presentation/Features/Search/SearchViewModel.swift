//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

@MainActor
@Observable
final class SearchViewModel {
    // MARK: - Published State
    var searchText: String = "" {
        didSet {
            guard searchText != oldValue else { return }
            scheduleSearch()
        }
    }
    var artists: [ArtistSearchResult] = []
    var isLoading: Bool = false
    var isLoadingMore: Bool = false
    var error: String?
    var hasSearched: Bool = false

    // MARK: - Pagination
    private var currentPage: Int = 1
    private var totalPages: Int = 0
    var canLoadMore: Bool { currentPage < totalPages }

    // MARK: - Dependencies
    private let searchUseCase: SearchArtistsUseCase
    private var searchTask: Task<Void, Never>?

    init(searchArtistsUseCase: SearchArtistsUseCase) {
        self.searchUseCase = searchArtistsUseCase
    }

    // MARK: - Private Setup
    private func scheduleSearch() {
        searchTask?.cancel()

        guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else {
            resetSearch()
            return
        }

        searchTask = Task {
            try? await Task.sleep(for: .milliseconds(500))
            guard !Task.isCancelled else { return }
            await search(query: searchText)
        }
    }

    // MARK: - Public Methods
    func search(query: String) async {
        resetPagination()
        hasSearched = true
        isLoading = true
        error = nil

        do {
            let result = try await searchUseCase.execute(query: query, page: 1)
            guard !Task.isCancelled else { return }
            artists = result.items
            currentPage = result.currentPage
            totalPages = result.totalPages
        } catch is CancellationError {
            // Silently ignore cancellation
        } catch {
            self.error = error.localizedDescription
            artists = []
        }
        isLoading = false
    }

    func loadNextPage() async {
        guard canLoadMore, !isLoadingMore, !searchText.isEmpty else { return }
        isLoadingMore = true
        let nextPage = currentPage + 1

        do {
            let result = try await searchUseCase.execute(query: searchText, page: nextPage)
            artists.append(contentsOf: result.items)
            currentPage = result.currentPage
            totalPages = result.totalPages
        } catch {
            self.error = error.localizedDescription
        }
        isLoadingMore = false
    }

    func clearSearch() {
        searchText = ""
        resetSearch()
    }

    // MARK: - Private Helpers
    private func resetSearch() {
        artists = []
        error = nil
        hasSearched = false
        resetPagination()
    }

    private func resetPagination() {
        currentPage = 1
        totalPages = 0
    }
}
