//
//  SettingsView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var currentHourlyRate: Double = 100.0

    // MARK: - Body
    var body: some View {
        NavigationStack {
            List {
                // 时薪设置
                Section {
                    hourlyRateCard

                    NavigationLink {
                        HourlyRateView()
                    } label: {
                        Label("💰 时薪设置", systemImage: "yensign.circle")
                    }

                    NavigationLink {
                        SceneManagementView()
                    } label: {
                        Label("📝 场景管理", systemImage: "square.list.below.rectangle")
                    }
                } header: {
                    Text("核心设置")
                }

                // 提醒设置
                Section {
                    NavigationLink {
                        ReminderSettingsView()
                    } label: {
                        Label("🔔 提醒设置", systemImage: "bell")
                    }
                } header: {
                    Text("提醒")
                }

                // 外观设置
                Section {
                    NavigationLink {
                        AppearanceSettingsView()
                    } label: {
                        Label("🎨 外观设置", systemImage: "paintbrush")
                    }
                } header: {
                    Text("外观")
                }

                // 数据管理
                Section {
                    NavigationLink {
                        DataManagementView()
                    } label: {
                        Label("💾 数据管理", systemImage: "externaldrive")
                    }
                } header: {
                    Text("数据")
                }

                // 关于
                Section {
                    NavigationLink {
                        AboutView()
                    } label: {
                        Label("ℹ️ 关于", systemImage: "info.circle")
                    }
                } header: {
                    Text("其他")
                }
            }
            .navigationTitle("设置")
            .task {
                await loadSettings()
            }
        }
    }

    // MARK: - Hourly Rate Card
    private var hourlyRateCard: some View {
        VStack(spacing: 12) {
            Text("当前时薪")
                .font(.caption)
                .foregroundColor(.secondary)

            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text("¥")
                    .font(.title3)

                Text(String(format: "%.2f", currentHourlyRate))
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .monospacedDigit()

                Text("/小时")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(10)
        .listRowInsets(EdgeInsets())
    }

    // MARK: - Methods
    private func loadSettings() async {
        let repository = SettingsRepository(modelContext: modelContext)
        if let settings = try? repository.getSettings() {
            currentHourlyRate = settings.getCurrentHourlyRate(for: Date())
        }
    }
}

#Preview {
    SettingsView()
}
