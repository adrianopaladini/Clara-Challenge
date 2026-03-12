//
// RepositoryContainer.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class RepositoryContainer {

    private let network: NetworkContainer

    init(network: NetworkContainer) {
        self.network = network
    }

    lazy var discogsRemoteDataSource = DiscogsRemoteDataSource(
        apiClient: network.apiClient
    )

    lazy var artistRepository: ArtistRepository = ArtistRepositoryImpl(
        remoteDataSource: discogsRemoteDataSource
    )
}
