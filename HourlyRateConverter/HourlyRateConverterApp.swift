//
//  HourlyRateConverterApp.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI
import SwiftData

@main
struct HourlyRateConverterApp: App {
    // MARK: - State
    @State private var appTheme: AppTheme = .light

    // MARK: - Body
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(colorScheme)
                .modelContainer(modelContainer)
                .task {
                    await initializeApp()
                }
        }
    }

    // MARK: - Computed Properties
    private var colorScheme: ColorScheme? {
        switch appTheme {
        case .light:
            return .light
        case .dark:
            return .dark
        case .auto:
            return nil
        }
    }

    // MARK: - Initialization
    private func initializeApp() async {
        // 初始化默认设置
        await createDefaultSettingsIfNeeded()
        await createDefaultScenesIfNeeded()

        // 加载主题
        if let settings = try? settingsRepository.getSettings() {
            appTheme = settings.theme
        }
    }

    private func createDefaultSettingsIfNeeded() async {
        let repository = SettingsRepository(modelContext: modelContainer.mainContext)

        if (try? repository.getSettings()) == nil {
            let settings = UserSettings(hourlyRate: 100.0)
            try? repository.save(settings)
        }
    }

    private func createDefaultScenesIfNeeded() async {
        let repository = SceneRepository(modelContext: modelContainer.mainContext)
        let existingScenes = await repository.getAllScenes()

        guard existingScenes.isEmpty else { return }

        let defaultScenes = PresetScenes.defaultScenes()
        for scene in defaultScenes {
            try? repository.save(scene)
        }
    }

    // MARK: - Dependencies
    private let settingsRepository: SettingsRepository = {
        SettingsRepository(modelContext: modelContainer.mainContext)
    }()

    private let modelContainer: ModelContainer = {
        let schema = Schema([
            UserSettings.self,
            SceneTemplate.self,
            TimeRecord.self
        ])

        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }()
}
