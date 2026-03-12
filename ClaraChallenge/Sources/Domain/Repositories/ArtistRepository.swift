//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

protocol ArtistRepository {
    func searchArtists(query: String, page: Int) async throws -> PaginatedResult<ArtistSearchResult>
    func getDetail(id: Int) async throws -> ArtistDetail
    func getAlbums(artistId: Int, page: Int) async throws -> PaginatedResult<Album>
}
