//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class GetDetailUseCase {
    private let repository: ArtistRepository

    init(repository: ArtistRepository) {
        self.repository = repository
    }

    func execute(artistId: Int) async throws -> ArtistDetail {
        try await repository.getDetail(id: artistId)
    }
}
