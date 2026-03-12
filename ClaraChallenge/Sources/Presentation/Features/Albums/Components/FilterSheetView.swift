//
// FilterSheetView.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

struct FilterSheetView: View {
    @Bindable var viewModel: AlbumsViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                // Year Filter
                if !viewModel.availableYears.isEmpty {
                    Section("Year") {
                        Picker("Year", selection: $viewModel.filter.year) {
                            Text("Any").tag(Optional<Int>.none)
                            ForEach(viewModel.availableYears, id: \.self) { year in
                                Text("\(year)").tag(Optional(year))
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 100)
                    }
                }

                // Genre Filter
                if !viewModel.availableGenres.isEmpty {
                    Section("Genre / Style") {
                        Picker("Genre", selection: $viewModel.filter.genre) {
                            Text("Any").tag(Optional<String>.none)
                            ForEach(viewModel.availableGenres, id: \.self) { genre in
                                Text(genre).tag(Optional(genre))
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 100)
                    }
                }

                // Label Filter
                if !viewModel.availableLabels.isEmpty {
                    Section("Label") {
                        Picker("Label", selection: $viewModel.filter.label) {
                            Text("Any").tag(Optional<String>.none)
                            ForEach(viewModel.availableLabels, id: \.self) { label in
                                Text(label).tag(Optional(label))
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 100)
                    }
                }

                if !viewModel.filter.isEmpty {
                    Section {
                        Button("Clear All Filters", role: .destructive) {
                            viewModel.clearFilters()
                        }
                    }
                }
            }
            .navigationTitle("Filter Albums")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
