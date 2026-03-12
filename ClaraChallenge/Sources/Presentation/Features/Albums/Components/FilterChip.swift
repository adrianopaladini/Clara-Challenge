//
// FilterChip.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct FilterChip: View {
    let label: String
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: 4) {
            Text(label)
                .font(.caption)
                .fontWeight(.medium)
            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.caption2)
                    .fontWeight(.bold)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(Color.accent.opacity(0.15))
        .foregroundStyle(.accent)
        .clipShape(Capsule())
    }
}
