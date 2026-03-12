import Foundation
@testable import ClaraChallenge

// MARK: - Mock Repository
final class MockArtistRepository: ArtistRepository {
    var searchResult: PaginatedResult<ArtistSearchResult>?
    var artistDetail: ArtistDetail?
    var releasesResult: PaginatedResult<Album>?
    var errorToThrow: Error?

    func searchArtists(query: String, page: Int) async throws -> PaginatedResult<ArtistSearchResult> {
        if let error = errorToThrow { throw error }
        return searchResult ?? PaginatedResult(items: [], currentPage: 1, totalPages: 0, totalItems: 0)
    }

    func getDetail(id: Int) async throws -> ArtistDetail {
        if let error = errorToThrow { throw error }
        return artistDetail ?? ArtistDetail(id: id, name: "Test", realName: nil, profile: nil, imageURL: nil, imageURLs: [], members: [], urls: [], namevariations: [])
    }

    func getAlbums(artistId: Int, page: Int) async throws -> PaginatedResult<Album> {
        if let error = errorToThrow { throw error }
        return releasesResult ?? PaginatedResult(items: [], currentPage: 1, totalPages: 0, totalItems: 0)
    }
}

// MARK: - Mock Remote Data Source
final class MockDiscogsRemoteDataSource: DiscogsRemoteDataSourceProtocol {
    var searchResponse: SearchResponseDTO?
    var artistDetailDTO: ArtistDetailDTO?
    var releasesResponse: AlbumResponseDTO?
    var errorToThrow: Error?

    func searchArtists(query: String, page: Int) async throws -> SearchResponseDTO {
        if let error = errorToThrow { throw error }
        return searchResponse ?? SearchResponseDTO(
            pagination: PaginationDTO(page: 1, pages: 0, perPage: 30, items: 0),
            results: []
        )
    }

    func getDetail(id: Int) async throws -> ArtistDetailDTO {
        if let error = errorToThrow { throw error }
        return artistDetailDTO ?? ArtistDetailDTO(id: id, name: "Test", realname: nil, profile: nil, images: nil, members: nil, urls: nil, namevariations: nil)
    }

    func getAlbums(artistId: Int, page: Int) async throws -> AlbumResponseDTO {
        if let error = errorToThrow { throw error }
        return releasesResponse ?? AlbumResponseDTO(
            pagination: PaginationDTO(page: 1, pages: 0, perPage: 30, items: 0),
            results: []
        )
    }
}

// MARK: - Test Fixtures
enum TestFixtures {
    static func makeArtist(id: Int = 1, name: String = "Radiohead") -> ArtistSearchResult {
        ArtistSearchResult(id: id, name: name, thumbnailURL: nil, type: "artist")
    }

    static func makeArtistDetail(id: Int = 1, name: String = "Radiohead", members: [BandMember] = []) -> ArtistDetail {
        ArtistDetail(id: id, name: name, realName: nil, profile: "A great band", imageURL: nil, imageURLs: [], members: members, urls: [], namevariations: [])
    }

    static func makeAlbum(id: Int = 1, title: String = "OK Computer", year: Int? = 1997, genre: String = "Rock", label: String = "Parlophone") -> Album {
        Album(id: id, title: title, artist: nil, year: year, country: nil, label: [label], genre: [genre], style: nil, format: ["LP"], thumbnailURL: nil, type: "release", resourceURL: nil)
    }

    static func makePaginatedArtists(count: Int = 3) -> PaginatedResult<ArtistSearchResult> {
        let artists = (1...count).map { makeArtist(id: $0, name: "Artist \($0)") }
        return PaginatedResult(items: artists, currentPage: 1, totalPages: 2, totalItems: count)
    }

    static func makePaginatedAlbums(albums: [Album]) -> PaginatedResult<Album> {
        PaginatedResult(items: albums, currentPage: 1, totalPages: 1, totalItems: albums.count)
    }
}
