import Testing
@testable import ClaraChallenge

@Suite("Repository Tests")
struct ArtistRepositoryImplTests {
    var dataSource: MockDiscogsRemoteDataSource!
    var sut: ArtistRepositoryImpl!

    init() {
        dataSource = MockDiscogsRemoteDataSource()
        sut = ArtistRepositoryImpl(remoteDataSource: dataSource)
    }

    @Test
    @MainActor
    func searchArtists_mapsResponseToDomain() async throws {
        dataSource.searchResponse = SearchResponseDTO(
            pagination: PaginationDTO(page: 1, pages: 3, perPage: 30, items: 90),
            results: [
                ArtistSearchResultDTO(id: 1, title: "Radiohead", thumb: "https://example.com/thumb.jpg", type: "artist", coverImage: nil)
            ]
        )

        let result = try await sut.searchArtists(query: "Radiohead", page: 1)

        #expect(result.items.count == 1)
        #expect(result.items.first?.id == 1)
        #expect(result.items.first?.name == "Radiohead")
        #expect(result.currentPage == 1)
        #expect(result.totalPages == 3)
    }

    @Test
    @MainActor
    func getArtistDetail_mapsResponseToDomain_withMembers() async throws {
        dataSource.artistDetailDTO = ArtistDetailDTO(
            id: 3840,
            name: "Radiohead",
            realname: nil,
            profile: "English rock band",
            images: [ArtistImageDTO(type: "primary", uri: "https://example.com/img.jpg", uri150: nil, width: nil, height: nil)],
            members: [
                BandMemberDTO(id: 101, name: "Thom Yorke", thumbnailUrl: nil, active: true, resourceUrl: nil),
                BandMemberDTO(id: 102, name: "Jonny Greenwood", thumbnailUrl: nil, active: true, resourceUrl: nil)
            ],
            urls: ["https://radiohead.com"],
            namevariations: ["Radio Head"]
        )

        let artist = try await sut.getDetail(id: 3840)

        #expect(artist.id == 3840)
        #expect(artist.name == "Radiohead")
        #expect(artist.profile == "English rock band")
        #expect(artist.members.count == 2)
        #expect(artist.members.first?.name == "Thom Yorke")
        #expect(artist.members.first?.active == true)
        #expect(artist.imageURL == "https://example.com/img.jpg")
    }

    @Test
    @MainActor
    func getArtistReleases_sortedByYearDescending() async throws {
        dataSource.releasesResponse = AlbumResponseDTO(
            pagination: PaginationDTO(page: 1, pages: 1, perPage: 30, items: 2),
            results: [
                AlbumDTO(id: 1, country: nil, title: "OK Computer", year: "1997", label: ["Parlophone"], genre: ["Rock"], style: nil, format: ["LP"], thumb: nil, coverImage: nil, type: "master", barcode: nil, resourceUrl: nil),
                AlbumDTO(id: 2, country: nil, title: "Kid A", year: "2000", label: ["Parlophone"], genre: ["Electronic"], style: nil, format: ["LP"], thumb: nil, coverImage: nil, type: "master", barcode: nil, resourceUrl: nil)
            ]
        )

        let result = try await sut.getAlbums(artistId: 3840, page: 1)

        #expect(result.items.count == 2)
        #expect(result.items.first?.year == 1997)
    }
}

// MARK: - Mapper Tests
@Suite("Mapping Tests")
struct MapperTests {
    @Test
    func searchResultDTO_mapsToDomain() {
        let dto = ArtistSearchResultDTO(id: 42, title: "Pink Floyd", thumb: "https://img.jpg", type: "artist", coverImage: nil)
        let domain = dto.toDomain()

        #expect(domain.id == 42)
        #expect(domain.name == "Pink Floyd")
        #expect(domain.thumbnailURL == "https://img.jpg")
        #expect(domain.type == "artist")
    }

    @Test
    func releaseDTO_mapsAlbumCorrectly() {
        let dto = AlbumDTO(id: 5, country: nil, title: "The Wall", year: "1979", label: ["Harvest"], genre: ["Rock"], style: ["Prog Rock"], format: ["2xLP"], thumb: "https://thumb.jpg", coverImage: nil, type: "master", barcode: nil, resourceUrl: "https://api.discogs.com/releases/5")
        let album = dto.toDomain()

        #expect(album.id == 5)
        #expect(album.title == "The Wall")
        #expect(album.year == 1979)
        #expect(album.label == ["Harvest"])
        #expect(album.genre == ["Rock"])
        #expect(album.format == ["2xLP"])
        #expect(album.thumbnailURL == "https://thumb.jpg")
    }

    @Test
    func artistDetailDTO_withEmptyProfile_returnsNilProfile() {
        let dto = ArtistDetailDTO(id: 1, name: "Test", realname: nil, profile: "", images: nil, members: nil, urls: nil, namevariations: nil)
        let domain = dto.toDomain()
        #expect(domain.profile == nil)
    }

    @Test
    func bandMemberDTO_defaultsActiveToTrue_whenNil() {
        let dto = BandMemberDTO(id: 1, name: "Member", thumbnailUrl: nil, active: nil, resourceUrl: nil)
        let domain = dto.toDomain()
        #expect(domain.active)
    }

    @Test
    func paginatedResult_hasNextPage_whenCurrentLessThanTotal() {
        let result = PaginatedResult(items: [Int](), currentPage: 1, totalPages: 3, totalItems: 90)
        #expect(result.hasNextPage)
    }

    @Test
    func paginatedResult_hasNextPage_isFalse_whenOnLastPage() {
        let result = PaginatedResult(items: [Int](), currentPage: 3, totalPages: 3, totalItems: 90)
        #expect(result.hasNextPage == false)
    }
}
