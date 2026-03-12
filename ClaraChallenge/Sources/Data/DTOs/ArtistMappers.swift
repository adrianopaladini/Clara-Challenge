//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

extension SearchResponseDTO {
    func toDomain() -> PaginatedResult<ArtistSearchResult> {
        PaginatedResult(
            items: results.map { $0.toDomain() },
            currentPage: pagination.page,
            totalPages: pagination.pages,
            totalItems: pagination.items
        )
    }
}

extension ArtistSearchResultDTO {
    func toDomain() -> ArtistSearchResult {
        ArtistSearchResult(
            id: id,
            name: title,
            thumbnailURL: thumb?.isEmpty == false ? thumb : coverImage,
            type: type ?? "artist"
        )
    }
}
