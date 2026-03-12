//
// UseCaseContainer.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class UseCaseContainer {

    private let repositories: RepositoryContainer

    init(repositories: RepositoryContainer) {
        self.repositories = repositories
    }

    lazy var searchArtistsUseCase = SearchArtistsUseCase(
        repository: repositories.artistRepository
    )

    lazy var getArtistDetailUseCase = GetDetailUseCase(
        repository: repositories.artistRepository
    )

    lazy var getArtistAlbumsUseCase = GetAlbumsUseCase(
        repository: repositories.artistRepository
    )
}
