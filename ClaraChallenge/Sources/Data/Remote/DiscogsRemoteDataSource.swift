//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

// MARK: - Discogs Remote Data Source Protocol
protocol DiscogsRemoteDataSourceProtocol {
    func searchArtists(query: String, page: Int) async throws -> SearchResponseDTO
    func getDetail(id: Int) async throws -> ArtistDetailDTO
    func getAlbums(artistId: Int, page: Int) async throws -> AlbumResponseDTO
}

// MARK: - Discogs Remote Data Source Implementation
final class DiscogsRemoteDataSource: DiscogsRemoteDataSourceProtocol {
    private let apiClient: DiscogsAPIClient

    init(apiClient: DiscogsAPIClient) {
        self.apiClient = apiClient
    }

    func searchArtists(query: String, page: Int) async throws -> SearchResponseDTO {
        try await apiClient.request(DiscogsEndpoint.searchArtists(query: query, page: page))
    }

    func getDetail(id: Int) async throws -> ArtistDetailDTO {
        try await apiClient.request(DiscogsEndpoint.detail(artistId: id))
    }

    func getAlbums(artistId: Int, page: Int) async throws -> AlbumResponseDTO {
        try await apiClient.request(DiscogsEndpoint.albums(artistId: artistId, page: page))
    }
}
