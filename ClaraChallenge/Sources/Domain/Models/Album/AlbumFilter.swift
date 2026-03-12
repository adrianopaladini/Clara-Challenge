//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

struct AlbumFilter: Equatable {
    var year: Int?
    var genre: String?
    var label: String?

    var isEmpty: Bool {
        year == nil && genre == nil && label == nil
    }
}
