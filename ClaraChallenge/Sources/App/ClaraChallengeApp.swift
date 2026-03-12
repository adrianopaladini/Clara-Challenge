//
// ClaraChallengeApp.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import SwiftUI

@main
struct ClaraChallengeApp: App {
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                SearchView(
                    viewModel: container.features.makeSearchViewModel(),
                    container: container.features
                )
            }
        }
    }
}
