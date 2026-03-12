//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

// MARK: - Configuration
enum DiscogsConfig {
    static let token = "WzTEzcxHQRYUXXjghTWJeYbaRbTGgsqroyTdRORf"
    static let pageSize = 30
}

// MARK: - Discogs Endpoints
enum DiscogsEndpoint: APIEndpoint {
    case searchArtists(query: String, page: Int)
    case detail(artistId: Int)
    case albums(artistId: Int, page: Int)

    var path: String {
        switch self {
        case .searchArtists, .albums:
            return "/database/search"
        case .detail(let artistId):
            return "/artists/\(artistId)"
        }
    }

    var queryItems: [URLQueryItem] {
        switch self {
        case .searchArtists(let query, let page):
            return [
                URLQueryItem(name: "q", value: query),
                URLQueryItem(name: "type", value: "artist"),
                URLQueryItem(name: "per_page", value: "\(DiscogsConfig.pageSize)"),
                URLQueryItem(name: "page", value: "\(page)")
            ]
        case .detail:
            return []
        case .albums(let artistId, let page):
            return [
                URLQueryItem(name: "artist_id", value: "\(artistId)"),
                URLQueryItem(name: "type", value: "master"),
                URLQueryItem(name: "per_page", value: "\(DiscogsConfig.pageSize)"),
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "sort", value: "year"),
                URLQueryItem(name: "sort_order", value: "desc")
            ]
        }
    }

    var method: HTTPMethod { .get }

    var timeout: TimeInterval { 10 }
}
