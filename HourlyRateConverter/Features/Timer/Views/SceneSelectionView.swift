//
//  SceneSelectionView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct SceneSelectionView: View {
    // MARK: - Observed Object
    @Observed var viewModel: TimerViewModel

    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {
            if viewModel.isLoading {
                ProgressView("加载中...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.scenes.isEmpty {
                emptyStateView
            } else {
                sceneListView
            }
        }
        .overlay(alignment: .bottom) {
            bottomButton
        }
    }

    // MARK: - Empty State View
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "tray")
                .font(.system(size: 60))
                .foregroundColor(.gray)

            Text("暂无场景")
                .font(.title2)
                .foregroundColor(.gray)

            Text("前往设置添加场景")
                .font(.subheadline)
                .foregroundColor(.gray)

            NavigationLink {
                SceneManagementView()
            } label: {
                Text("去设置")
                    .font(.subheadline)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Scene List View
    private var sceneListView: some View {
        ScrollView {
            VStack(spacing: 12) {
                headerView

                ForEach(viewModel.scenes) { scene in
                    NavigationLink {
                        TimerRunningView(viewModel: viewModel, scene: scene)
                    } label: {
                        SceneCard(scene: scene)
                    }
                    .buttonStyle(.plain)
                }

                Spacer(minLength: 80)
            }
            .padding()
        }
    }

    // MARK: - Header View
    private var headerView: some View {
        VStack(spacing: 8) {
            Text("选择要计算的场景")
                .font(.title2)
                .fontWeight(.bold)

            if let settings = try? SettingsRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self))).getSettings() {
                Text("当前时薪：\(CurrencyFormatter.formatHourlyRate(settings.getCurrentHourlyRate()))")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom, 8)
    }

    // MARK: - Bottom Button
    private var bottomButton: some View {
        VStack(spacing: 0) {
            Divider()

            Button {
                // 打开手动输入视图（待实现）
            } label: {
                Text("直接输入时间")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
        }
        .background(Color(UIColor.systemBackground))
    }
}

#Preview {
    NavigationStack {
        SceneSelectionView(viewModel: TimerViewModel(
            settingsRepository: SettingsRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext),
            sceneRepository: SceneRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext),
            timeRecordRepository: TimeRecordRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext)
        ))
    }
}
