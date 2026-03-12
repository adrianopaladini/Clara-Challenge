//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class SearchArtistsUseCase {
    private let repository: ArtistRepository

    init(repository: ArtistRepository) {
        self.repository = repository
    }

    func execute(query: String, page: Int = 1) async throws -> PaginatedResult<ArtistSearchResult> {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else {
            return PaginatedResult(items: [], currentPage: 1, totalPages: 0, totalItems: 0)
        }
        return try await repository.searchArtists(query: query, page: page)
    }
}
