//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

@MainActor
@Observable
final class ArtistDetailViewModel {
    // MARK: - Published State
    var artist: ArtistDetail?
    var isLoading: Bool = false
    var error: String?

    // MARK: - Properties
    let artistId: Int
    let artistName: String

    // MARK: - Dependencies
    private let getDetailUseCase: GetDetailUseCase

    init(artistId: Int, artistName: String, getDetailUseCase: GetDetailUseCase) {
        self.artistId = artistId
        self.artistName = artistName
        self.getDetailUseCase = getDetailUseCase
    }

    func loadArtist() async {
        isLoading = true
        error = nil
        do {
            artist = try await getDetailUseCase.execute(artistId: artistId)
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }

    func loadArtistIfNeeded() async {
        guard artist == nil, !isLoading else { return }
        await loadArtist()
    }
}
