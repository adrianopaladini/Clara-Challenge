//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

struct SearchResponseDTO: Decodable {
    let pagination: PaginationDTO
    let results: [ArtistSearchResultDTO]
}

struct PaginationDTO: Decodable {
    let page: Int
    let pages: Int
    let perPage: Int
    let items: Int
}

struct ArtistSearchResultDTO: Decodable {
    let id: Int
    let title: String
    let thumb: String?
    let type: String?
    let coverImage: String?
}
