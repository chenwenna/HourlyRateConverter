//
//  SceneRepository.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftData

@MainActor
final class SceneRepository {
    // MARK: - Properties
    private let modelContext: ModelContext

    // MARK: - Initializer
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - Methods
    func getAllScenes() async -> [SceneTemplate] {
        let descriptor = FetchDescriptor<SceneTemplate>(
            sortBy: [SortDescriptor(\.sortOrder)]
        )
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            print("Error fetching scenes: \(error)")
            return []
        }
    }

    func getScene(by id: UUID) throws -> SceneTemplate {
        let descriptor = FetchDescriptor<SceneTemplate>(
            predicate: #Predicate { $0.id == id }
        )
        let scenes = try modelContext.fetch(descriptor)

        guard let scene = scenes.first else {
            throw RepositoryError.notFound
        }

        return scene
    }

    func save(_ scene: SceneTemplate) throws {
        scene.updatedAt = Date()
        modelContext.insert(scene)
        try modelContext.save()
    }

    func update(_ scene: SceneTemplate) throws {
        scene.updatedAt = Date()
        try modelContext.save()
    }

    func delete(_ scene: SceneTemplate) throws {
        modelContext.delete(scene)
        try modelContext.save()
    }

    func reorderScenes(_ scenes: [SceneTemplate]) throws {
        for (index, scene) in scenes.enumerated() {
            scene.sortOrder = index
        }
        try modelContext.save()
    }
}
