//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

struct ArtistDetailDTO: Decodable {
    let id: Int
    let name: String
    let realname: String?
    let profile: String?
    let images: [ArtistImageDTO]?
    let members: [BandMemberDTO]?
    let urls: [String]?
    let namevariations: [String]?
}

struct ArtistImageDTO: Decodable {
    let type: String?
    let uri: String?
    let uri150: String?
    let width: Int?
    let height: Int?
}

struct BandMemberDTO: Decodable {
    let id: Int
    let name: String
    let thumbnailUrl: String?
    let active: Bool?
    let resourceUrl: String?
}
