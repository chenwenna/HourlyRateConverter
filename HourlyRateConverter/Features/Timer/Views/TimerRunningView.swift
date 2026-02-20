//
//  TimerRunningView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct TimerRunningView: View {
    // MARK: - Observed Object
    @Observed var viewModel: TimerViewModel
    let scene: SceneTemplate?

    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {
            // 顶部导航
            headerView

            Spacer()

            // 计时显示
            timerDisplay
                .padding()

            Spacer()

            // 对比参考
            if !viewModel.comparisonPhrases.isEmpty {
                comparisonPhrasesView
            }

            Spacer()
        }
        .overlay(alignment: .bottom) {
            bottomButtons
        }
        .onAppear {
            if let scene = scene {
                viewModel.startTimer(scene: scene)
            }
        }
    }

    // MARK: - Header View
    private var headerView: some View {
        HStack {
            Button {
                viewModel.abandonTimer()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)
            }

            Spacer()

            Text(displaySceneName)
                .font(.headline)

            Spacer()

            if viewModel.isPaused {
                Button {
                    viewModel.resumeTimer()
                } label: {
                    Text("继续")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.blue)
                }
            } else {
                Button {
                    viewModel.pauseTimer()
                } label: {
                    Text("暂停")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.blue)
                }
            }

            Button {
                Task {
                    await viewModel.stopTimer()
                }
            } label: {
                Text("停止")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(UIColor.systemBackground))
    }

    // MARK: - Timer Display
    private var timerDisplay: some View {
        VStack(spacing: 16) {
            // 时间
            Text(viewModel.formattedTime)
                .font(.system(size: 64, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
                .monospacedDigit()

            // 时间成本
            VStack(spacing: 8) {
                Text("时间成本")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(viewModel.formattedCost)
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.orange)
                    .monospacedDigit()
            }
        }
        .padding(32)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(20)
    }

    // MARK: - Comparison Phrases View
    private var comparisonPhrasesView: some View {
        VStack(spacing: 16) {
            Text("这段时间可以...")
                .font(.headline)
                .padding(.bottom, 8)

            VStack(spacing: 12) {
                ForEach(viewModel.comparisonPhrases, id: \.self) { phrase in
                    HStack {
                        Image(systemName: "checkmark")
                            .foregroundColor(.green)

                        Text(phrase)
                            .font(.subheadline)

                        Spacer()
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity)
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(12)
        }
        .padding(.horizontal)
    }

    // MARK: - Bottom Buttons
    private var bottomButtons: some View {
        VStack(spacing: 0) {
            Divider()

            Button {
                // 编辑对比文案（待实现）
            } label: {
                Text("编辑对比文案")
                    .font(.subheadline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
        }
        .background(Color(UIColor.systemBackground))
    }

    // MARK: - Computed Properties
    private var displaySceneName: String {
        if let scene = scene {
            return scene.name
        } else if let selectedScene = viewModel.selectedScene {
            return selectedScene.name
        } else {
            return "计时中"
        }
    }
}

#Preview {
    let scene = SceneTemplate(name: "刷短视频", iconName: "iphone")
    TimerRunningView(viewModel: TimerViewModel(
        settingsRepository: SettingsRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext),
        sceneRepository: SceneRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext),
        timeRecordRepository: TimeRecordRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext)
    ), scene: scene)
}
