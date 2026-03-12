//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

extension AlbumResponseDTO {
    func toDomain() -> PaginatedResult<Album> {
        PaginatedResult(
            items: results.map { $0.toDomain() },
            currentPage: pagination.page,
            totalPages: pagination.pages,
            totalItems: pagination.items
        )
    }
}

extension AlbumDTO {
    func toDomain() -> Album {
        let components = title.components(separatedBy: " - ")
        let artistName = components.count > 1 ? components.first : nil
        let albumTitle = components.count > 1 ? components.dropFirst().joined(separator: " - ") : title

        return Album(
            id: id,
            title: albumTitle,
            artist: artistName,
            year: year.flatMap { Int($0) },
            country: country,
            label: label?.isEmpty == false ? label : nil,
            genre: genre?.isEmpty == false ? genre : nil,
            style: style?.isEmpty == false ? style : nil,
            format: format.flatMap { $0.isEmpty ? nil : Array(Set($0)) },
            thumbnailURL: thumb?.isEmpty == false ? thumb : nil,
            type: type ?? "release",
            resourceURL: resourceUrl
        )
    }
}
