//
//  AppearanceSettingsView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct AppearanceSettingsView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var selectedTheme: AppTheme = .light

    // MARK: - Body
    var body: some View {
        Form {
            Section {
                Picker("主题", selection: $selectedTheme) {
                    ForEach(AppTheme.allCases) { theme in
                        Label(theme.displayName, systemImage: themeIcon(for: theme))
                            .tag(theme)
                    }
                }
                .pickerStyle(.menu)
                .onChange(of: selectedTheme) { oldValue, newValue in
                    saveTheme()
                }
            } header: {
                Text("🎨 外观")
            } footer: {
                Text("选择你喜欢的主题风格")
            }

            // 预览
            Section {
                VStack(spacing: 12) {
                    HStack {
                        Image(systemName: "yensign.circle")

                        Text("时间成本示例")
                            .fontWeight(.medium)

                        Spacer()

                        Text("¥ 100.00")
                            .font(.headline)
                            .foregroundColor(.orange)
                    }

                    Divider()

                    HStack {
                        Image(systemName: "checkmark.circle")

                        Text("完成1个任务 💼")
                            .font(.subheadline)
                    }
                }
                .padding()
                .background(Color(UIColor.secondarySystemGroupedBackground))
                .cornerRadius(10)
            } header: {
                Text("预览")
            }
        }
        .navigationTitle("外观设置")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await loadSettings()
        }
    }

    // MARK: - Methods
    private func loadSettings() async {
        if let settings = try? SettingsRepository(modelContext: modelContext).getSettings() {
            selectedTheme = settings.theme
        }
    }

    private func saveTheme() {
        if let settings = try? SettingsRepository(modelContext: modelContext).getSettings() {
            settings.theme = selectedTheme
            try? SettingsRepository(modelContext: modelContext).update(settings)
        }
    }

    private func themeIcon(for theme: AppTheme) -> String {
        switch theme {
        case .light:
            return "sun.max"
        case .dark:
            return "moon"
        case .auto:
            return "circle.lefthalf.filled"
        }
    }
}

#Preview {
    NavigationStack {
        AppearanceSettingsView()
    }
}
