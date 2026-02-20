//
//  SettingsRepository.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftData

@MainActor
final class SettingsRepository {
    // MARK: - Properties
    private let modelContext: ModelContext

    // MARK: - Initializer
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - Methods
    func getSettings() throws -> UserSettings {
        let descriptor = FetchDescriptor<UserSettings>()
        let settings = try modelContext.fetch(descriptor)

        guard let firstSetting = settings.first else {
            throw RepositoryError.notFound
        }

        return firstSetting
    }

    func save(_ settings: UserSettings) throws {
        settings.updatedAt = Date()
        modelContext.insert(settings)
        try modelContext.save()
    }

    func update(_ settings: UserSettings) throws {
        settings.updatedAt = Date()
        try modelContext.save()
    }
}

// MARK: - RepositoryError
enum RepositoryError: Error {
    case notFound
    case saveFailed
}
