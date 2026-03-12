//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

struct ArtistDetail: Identifiable, Equatable {
    let id: Int
    let name: String
    let realName: String?
    let profile: String?
    let imageURL: String?
    let imageURLs: [String]
    let members: [BandMember]
    let urls: [String]
    let namevariations: [String]
}

struct BandMember: Identifiable, Equatable {
    let id: Int
    let name: String
    let thumbnailURL: String?
    let active: Bool
}
