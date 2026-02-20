//
//  TimerView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI
import SwiftData

struct TimerView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var viewModel: TimerViewModel
    @State private var selectedScene: SceneTemplate?

    // MARK: - Initialization
    init(viewModel: TimerViewModel? = nil) {
        if let vm = viewModel {
            self._viewModel = State(initialValue: vm)
        } else {
            let settingsRepository = SettingsRepository(modelContext: modelContext)
            let sceneRepository = SceneRepository(modelContext: modelContext)
            let timeRecordRepository = TimeRecordRepository(modelContext: modelContext)
            self._viewModel = State(initialValue: TimerViewModel(
                settingsRepository: settingsRepository,
                sceneRepository: sceneRepository,
                timeRecordRepository: timeRecordRepository
            ))
        }
    }

    // MARK: - Body
    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isRunning {
                    TimerRunningView(viewModel: viewModel)
                } else if viewModel.showCostComparison {
                    CostComparisonView(viewModel: viewModel)
                } else {
                    SceneSelectionView(viewModel: viewModel)
                }
            }
            .navigationTitle("计时")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await viewModel.loadScenes()
            }
            .alert("错误", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("确定") {
                    viewModel.errorMessage = nil
                }
            } message: {
                if let error = viewModel.errorMessage {
                    Text(error)
                }
            }
        }
    }
}

#Preview {
    TimerView()
}
