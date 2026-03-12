//
// MembersSectionView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct MembersSectionView: View {
    let members: [BandMember]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Members")
                .font(.headline)
                .fontWeight(.semibold)
                .padding(.horizontal)

            ForEach(members) { member in
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: member.thumbnailURL ?? "")) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        default:
                            Image(systemName: "person.fill")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(width: 40, height: 40)
                    .background(Color(.tertiarySystemFill))
                    .clipShape(Circle())

                    VStack(alignment: .leading, spacing: 2) {
                        Text(member.name)
                            .font(.body)
                            .fontWeight(.medium)
                        Text(member.active ? "Active" : "Former member")
                            .font(.caption)
                            .foregroundStyle(member.active ? .green : .secondary)
                    }

                    Spacer()
                }
                .padding(.horizontal)

                if member.id != members.last?.id {
                    Divider().padding(.leading, 64)
                }
            }
        }
        .padding(.vertical)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
