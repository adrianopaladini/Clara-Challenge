//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class ArtistRepositoryImpl: ArtistRepository {
    private let remoteDataSource: DiscogsRemoteDataSourceProtocol

    init(remoteDataSource: DiscogsRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }

    func searchArtists(query: String, page: Int) async throws -> PaginatedResult<ArtistSearchResult> {
        let dto = try await remoteDataSource.searchArtists(query: query, page: page)
        return dto.toDomain()
    }

    func getDetail(id: Int) async throws -> ArtistDetail {
        let dto = try await remoteDataSource.getDetail(id: id)
        return dto.toDomain()
    }

    func getAlbums(artistId: Int, page: Int) async throws -> PaginatedResult<Album> {
        let dto = try await remoteDataSource.getAlbums(artistId: artistId, page: page)
        return dto.toDomain()
    }
}
