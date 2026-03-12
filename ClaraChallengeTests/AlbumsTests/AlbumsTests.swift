import Testing
import Foundation
@testable import ClaraChallenge

@Suite("Albums ViewModel Tests")
@MainActor
struct AlbumsViewModelTests {
    var repository: MockArtistRepository!
    var sut: AlbumsViewModel!

    init() {
        repository = MockArtistRepository()
        sut = AlbumsViewModel(
            artistId: 1,
            artistName: "Radiohead",
            getReleasesUseCase: GetAlbumsUseCase(repository: repository)
        )
    }

    @Test
    func initialState() {
        #expect(sut.allAlbums.isEmpty)
        #expect(sut.filteredAlbums.isEmpty)
        #expect(sut.filter.isEmpty)
        #expect(sut.isLoading == false)
    }

    @Test
    func loadReleases_populatesAlbums() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, title: "OK Computer", year: 1997),
            TestFixtures.makeAlbum(id: 2, title: "Kid A", year: 2000),
            TestFixtures.makeAlbum(id: 3, title: "Amnesiac", year: 2001)
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)

        await sut.loadReleases()

        #expect(sut.allAlbums.count == 3)
        #expect(sut.filteredAlbums.count == 3)
    }

    @Test
    func loadReleases_sortsByYearDescending() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, year: 1997),
            TestFixtures.makeAlbum(id: 2, year: 2003),
            TestFixtures.makeAlbum(id: 3, year: 2000)
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)

        await sut.loadReleases()

        let years = sut.filteredAlbums.compactMap { $0.year }
        #expect(years == [2003, 2000, 1997])
    }

    @Test
    func filterByYear_showsOnlyMatchingAlbums() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, title: "OK Computer", year: 1997),
            TestFixtures.makeAlbum(id: 2, title: "Kid A", year: 2000),
            TestFixtures.makeAlbum(id: 3, title: "Amnesiac", year: 2001)
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)
        await sut.loadReleases()

        sut.filter.year = 2000

        #expect(sut.filteredAlbums.count == 1)
        #expect(sut.filteredAlbums.first?.title == "Kid A")
    }

    @Test
    func filterByGenre_showsOnlyMatchingAlbums() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, genre: "Rock"),
            TestFixtures.makeAlbum(id: 2, genre: "Electronic"),
            TestFixtures.makeAlbum(id: 3, genre: "Rock")
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)
        await sut.loadReleases()

        sut.filter.genre = "Electronic"

        #expect(sut.filteredAlbums.count == 1)
    }

    @Test
    func filterByLabel_showsOnlyMatchingAlbums() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, label: "Parlophone"),
            TestFixtures.makeAlbum(id: 2, label: "XL Recordings"),
            TestFixtures.makeAlbum(id: 3, label: "Parlophone")
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)
        await sut.loadReleases()

        sut.filter.label = "XL Recordings"

        #expect(sut.filteredAlbums.count == 1)
    }

    @Test
    func clearFilters_showsAllAlbums() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, year: 1997, genre: "Rock", label: "Parlophone"),
            TestFixtures.makeAlbum(id: 2, year: 2000, genre: "Electronic", label: "XL")
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)
        await sut.loadReleases()
        sut.filter.year = 1997
        #expect(sut.filteredAlbums.count == 1)

        sut.clearFilters()

        #expect(sut.filteredAlbums.count == 2)
        #expect(sut.filter.isEmpty)
    }

    @Test
    func loadReleases_withError_setsError() async {
        repository.errorToThrow = APIError.networkError(URLError(.notConnectedToInternet))

        await sut.loadReleases()

        #expect(sut.error != nil)
        #expect(sut.allAlbums.isEmpty)
    }

    @Test
    func buildFilterOptions_populatesAvailableValues() async {
        let albums = [
            TestFixtures.makeAlbum(id: 1, year: 1997, genre: "Rock", label: "Parlophone"),
            TestFixtures.makeAlbum(id: 2, year: 2000, genre: "Electronic", label: "XL Recordings"),
            TestFixtures.makeAlbum(id: 3, year: 2000, genre: "Rock", label: "Parlophone")
        ]
        repository.releasesResult = TestFixtures.makePaginatedAlbums(albums: albums)

        await sut.loadReleases()

        #expect(sut.availableYears.sorted(by: >) == [2000, 1997])
        #expect(sut.availableGenres.contains("Rock"))
        #expect(sut.availableGenres.contains("Electronic"))
        #expect(sut.availableLabels.contains("Parlophone"))
    }
}

// MARK: - Album Filter Tests
@Suite("Album Filter Tests")
struct AlbumFilterTests {
    @Test
    func emptyFilter_isTrue_whenNoValuesSet() {
        let filter = AlbumFilter()
        #expect(filter.isEmpty)
    }

    @Test
    func emptyFilter_isFalse_whenYearSet() {
        var filter = AlbumFilter()
        filter.year = 2000
        #expect(filter.isEmpty == false)
    }

    @Test
    func emptyFilter_isFalse_whenGenreSet() {
        var filter = AlbumFilter()
        filter.genre = "Rock"
        #expect(filter.isEmpty == false)
    }

    @Test
    func emptyFilter_isFalse_whenLabelSet() {
        var filter = AlbumFilter()
        filter.label = "Parlophone"
        #expect(filter.isEmpty == false)
    }
}
