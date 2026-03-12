//
// AppContainer.swift
// ClaraChallenge
//
//  © 2026 Beyond Swift
//

import Foundation

final class AppContainer {

    lazy var network = NetworkContainer()

    lazy var repositories = RepositoryContainer(
        network: network
    )

    lazy var useCases = UseCaseContainer(
        repositories: repositories
    )

    lazy var features = FeatureContainer(
        useCases: useCases
    )
}
