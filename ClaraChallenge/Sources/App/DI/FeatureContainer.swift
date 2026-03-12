//
// FeatureContainer.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class FeatureContainer {

    private let useCases: UseCaseContainer

    init(useCases: UseCaseContainer) {
        self.useCases = useCases
    }

    func makeSearchViewModel() -> SearchViewModel {
        SearchViewModel(
            searchArtistsUseCase: useCases.searchArtistsUseCase
        )
    }

    func makeArtistDetailViewModel(artistId: Int, artistName: String) -> ArtistDetailViewModel {
        ArtistDetailViewModel(
            artistId: artistId,
            artistName: artistName,
            getDetailUseCase: useCases.getArtistDetailUseCase
        )
    }

    func makeAlbumListViewModel(artistId: Int, artistName: String) -> AlbumsViewModel {
        AlbumsViewModel(
            artistId: artistId,
            artistName: artistName,
            getReleasesUseCase: useCases.getArtistAlbumsUseCase
        )
    }

}
