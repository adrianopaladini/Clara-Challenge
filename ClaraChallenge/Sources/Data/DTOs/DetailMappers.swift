//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

extension ArtistDetailDTO {
    func toDomain() -> ArtistDetail {
        let primaryImage = images?.first?.uri
        let allImages = images?.compactMap { $0.uri }.dropFirst().map { $0 } ?? []

        return ArtistDetail(
            id: id,
            name: name,
            realName: realname,
            profile: profile?.isEmpty == false ? profile : nil,
            imageURL: primaryImage,
            imageURLs: allImages,
            members: members?.map { $0.toDomain() } ?? [],
            urls: urls ?? [],
            namevariations: namevariations ?? []
        )
    }
}

extension BandMemberDTO {
    func toDomain() -> BandMember {
        BandMember(
            id: id,
            name: name,
            thumbnailURL: thumbnailUrl?.isEmpty == false ? thumbnailUrl : nil,
            active: active ?? true
        )
    }
}
