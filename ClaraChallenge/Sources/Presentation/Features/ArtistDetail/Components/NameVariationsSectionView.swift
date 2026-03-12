//
// NameVariationsSectionView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct NameVariationsSectionView: View {
    let variations: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Also Known As")
                .font(.headline)
                .fontWeight(.semibold)

            FlowLayout(spacing: 6) {
                ForEach(variations, id: \.self) { name in
                    Text(name)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(Capsule())
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
