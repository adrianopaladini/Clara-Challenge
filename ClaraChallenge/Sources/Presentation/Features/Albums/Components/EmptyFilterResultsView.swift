//
// EmptyFilterResultsView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct EmptyFilterResultsView: View {
        let onClearFilters: () -> Void

        var body: some View {
            VStack(spacing: 16) {
                Image(systemName: "line.3.horizontal.decrease.circle")
                    .font(.system(size: 72))
                    .foregroundStyle(.tertiary)
                VStack(spacing: 8) {
                    Text("No Results")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("Try adjusting your filters.")
                        .foregroundStyle(.secondary)
                }
                Button("Clear Filters") {
                    onClearFilters()
                }
                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
