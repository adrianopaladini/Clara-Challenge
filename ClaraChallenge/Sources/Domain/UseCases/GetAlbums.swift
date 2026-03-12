//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class GetAlbumsUseCase {
    private let repository: ArtistRepository

    init(repository: ArtistRepository) {
        self.repository = repository
    }

    func execute(artistId: Int, page: Int = 1) async throws -> PaginatedResult<Album> {
        try await repository.getAlbums(artistId: artistId, page: page)
    }
}
