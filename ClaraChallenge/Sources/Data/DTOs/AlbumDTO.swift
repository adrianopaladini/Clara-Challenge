//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

struct AlbumResponseDTO: Decodable {
    let pagination: PaginationDTO
    let results: [AlbumDTO]
}

struct AlbumDTO: Decodable {
    let id: Int
    let country: String?
    let title: String
    let year: String?
    let label: [String]?
    let genre: [String]?
    let style: [String]?
    let format: [String]?
    let thumb: String?
    let coverImage: String?
    let type: String?
    let barcode: [String]?
    let resourceUrl: String?
}
