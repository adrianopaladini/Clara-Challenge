//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

struct Album: Identifiable, Equatable {
    let id: Int
    let title: String
    let artist: String?
    let year: Int?
    let country: String?
    let label: [String]?
    let genre: [String]?
    let style: [String]?
    let format: [String]?
    let thumbnailURL: String?
    let type: String
    let resourceURL: String?
}
