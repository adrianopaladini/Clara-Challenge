import Testing
import Foundation
@testable import ClaraChallenge

@Suite("Search Artists Use Case")
@MainActor
struct SearchArtistsUseCaseTests {
    var repository: MockArtistRepository!
    var sut: SearchArtistsUseCase!

    init() {
        repository = MockArtistRepository()
        sut = SearchArtistsUseCase(repository: repository)
    }

    @Test
    func execute_withValidQuery_returnsResults() async throws {
        repository.searchResult = TestFixtures.makePaginatedArtists(count: 3)

        let result = try await sut.execute(query: "Radiohead", page: 1)

        #expect(result.items.count == 3)
        #expect(result.currentPage == 1)
        #expect(result.totalPages == 2)
    }

    @Test
    func execute_withEmptyQuery_returnsEmpty() async throws {
        let result = try await sut.execute(query: "", page: 1)

        #expect(result.items.isEmpty)
        #expect(result.totalPages == 0)
    }

    @Test
    func execute_withWhitespaceQuery_returnsEmpty() async throws {
        let result = try await sut.execute(query: "   ", page: 1)

        #expect(result.items.isEmpty)
    }

    @Test
    func execute_whenRepositoryThrows_propagatesError() async {
        repository.errorToThrow = APIError.networkError(URLError(.notConnectedToInternet))

        await #expect(throws: APIError.self) {
            try await sut.execute(query: "Radiohead")
        }
    }
}

// MARK: - Search View Model Tests
@Suite("Search View Model Tests")
@MainActor
struct SearchViewModelTests {
    var repository: MockArtistRepository!
    var sut: SearchViewModel!

    init() {
        repository = MockArtistRepository()
        sut = SearchViewModel(searchArtistsUseCase: SearchArtistsUseCase(repository: repository))
    }

    @Test
    func initialState() {
        #expect(sut.artists.isEmpty)
        #expect(sut.isLoading == false)
        #expect(sut.hasSearched == false)
        #expect(sut.error == nil)
        #expect(sut.searchText.isEmpty)
    }

    @Test
    func search_withResults_updatesArtists() async {
        let expected = TestFixtures.makePaginatedArtists(count: 5)
        repository.searchResult = expected

        await sut.search(query: "Radiohead")

        #expect(sut.artists.count == 5)
        #expect(sut.hasSearched)
        #expect(sut.isLoading == false)
        #expect(sut.error == nil)
    }

    @Test
    func search_withError_setsErrorMessage() async {
        repository.errorToThrow = APIError.networkError(URLError(.notConnectedToInternet))

        await sut.search(query: "Radiohead")

        #expect(sut.artists.isEmpty)
        #expect(sut.error != nil)
        #expect(sut.hasSearched)
    }

    @Test
    func canLoadMore_whenHasNextPage_isTrue() async {
        repository.searchResult = TestFixtures.makePaginatedArtists(count: 3)
        await sut.search(query: "test")

        #expect(sut.canLoadMore)
    }

    @Test
    func loadNextPage_appendsResults() async {
        repository.searchResult = TestFixtures.makePaginatedArtists(count: 3)
        sut.searchText = "test"
        await sut.search(query: "test")

        let moreArtists = PaginatedResult(
            items: [TestFixtures.makeArtist(id: 10, name: "New Artist")],
            currentPage: 2,
            totalPages: 2,
            totalItems: 4
        )
        repository.searchResult = moreArtists

        await sut.loadNextPage()

        #expect(sut.artists.count == 4)
        #expect(sut.canLoadMore == false)
    }

    @Test
    func clearSearch_resetsState() async {
        repository.searchResult = TestFixtures.makePaginatedArtists(count: 3)
        await sut.search(query: "Radiohead")

        sut.clearSearch()

        #expect(sut.artists.isEmpty)
        #expect(sut.hasSearched == false)
        #expect(sut.error == nil)
    }
}
