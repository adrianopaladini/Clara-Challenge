//
// ProfileSectionView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct ProfileSectionView: View {
    let profile: String
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("About")
                .font(.headline)
                .fontWeight(.semibold)

            Text(profile)
                .font(.body)
                .foregroundStyle(.secondary)
                .lineLimit(isExpanded ? nil : 5)

            if profile.count > 200 {
                Button(isExpanded ? "Show less" : "Show more") {
                    withAnimation { isExpanded.toggle() }
                }
                .font(.subheadline)
                .fontWeight(.medium)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
