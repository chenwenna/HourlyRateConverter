//
//  CostComparisonView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct CostComparisonView: View {
    // MARK: - Observed Object
    @Observed var viewModel: TimerViewModel

    // MARK: - Environment
    @Environment(\.dismiss) private var dismiss

    // MARK: - State
    @FocusState private var isInputFocused: Bool

    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // 场景信息
                sceneInfoView

                // 时间信息
                timeInfoView

                // 时间成本
                timeCostView

                // 节省金额输入
                savedAmountInputView

                // 对比结果
                if viewModel.savedAmount.isEmpty == false {
                    comparisonResultView
                }

                // 建议
                suggestionView
            }
            .padding()
        }
        .navigationTitle("时间成本分析")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("返回") {
                    viewModel.discardComparison()
                }
            }
        }
        .overlay(alignment: .bottom) {
            bottomButtons
        }
    }

    // MARK: - Scene Info View
    private var sceneInfoView: some View {
        VStack(spacing: 12) {
            HStack {
                if let scene = viewModel.selectedScene {
                    Image(systemName: scene.iconName)
                        .font(.system(size: 32))

                    Text(scene.name)
                        .font(.title2)
                        .fontWeight(.bold)

                    Spacer()
                }
            }
            .padding()
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(12)
        }
    }

    // MARK: - Time Info View
    private var timeInfoView: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "timer")

                Text("耗时")
                    .fontWeight(.medium)

                Spacer()

                Text(viewModel.formattedTime)
                    .fontWeight(.semibold)
                    .monospacedDigit()
            }
            .padding()
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(12)
        }
    }

    // MARK: - Time Cost View
    private var timeCostView: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "yensign.circle")

                Text("时间成本")
                    .fontWeight(.medium)

                Spacer()

                Text(viewModel.formattedCost)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
                    .monospacedDigit()
            }
            .padding()
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(12)
        }
    }

    // MARK: - Saved Amount Input View
    private var savedAmountInputView: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "plus.circle")

                Text("节省金额（可选）")
                    .fontWeight(.medium)

                Spacer()
            }

            HStack {
                Text("¥")
                    .foregroundColor(.secondary)

                TextField("0.00", text: $viewModel.savedAmount)
                    .keyboardType(.decimalPad)
                    .focused($isInputFocused)
                    .onChange(of: viewModel.savedAmount) { oldValue, newValue in
                        // 限制输入格式
                        let filtered = newValue.filter { "0123456789.".contains($0) }
                        if filtered != newValue {
                            viewModel.savedAmount = filtered
                        }
                    }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(UIColor.tertiarySystemGroupedBackground))
            .cornerRadius(8)
        }
        .padding()
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(12)
    }

    // MARK: - Comparison Result View
    private var comparisonResultView: some View {
        VStack(spacing: 16) {
            Divider()

            HStack {
                Text("📊 对比结果")
                    .font(.headline)

                Spacer()
            }

            VStack(spacing: 12) {
                HStack {
                    Text("时间成本")
                        .foregroundColor(.secondary)

                    Spacer()

                    Text(viewModel.formattedCost)
                        .monospacedDigit()
                }

                if let saved = CurrencyFormatter.parse(viewModel.savedAmount), saved > 0 {
                    HStack {
                        Text("节省金额")
                            .foregroundColor(.secondary)

                        Spacer()

                        Text(CurrencyFormatter.format(saved))
                            .foregroundColor(.green)
                            .monospacedDigit()
                    }
                }

                Divider()

                if let netLoss = viewModel.netLoss, netLoss > 0 {
                    HStack {
                        Text("⚠️ 你的净损失")
                            .fontWeight(.medium)

                        Spacer()

                        Text(viewModel.formattedNetLoss ?? "")
                            .font(.headline)
                            .foregroundColor(.red)
                            .monospacedDigit()
                    }
                } else {
                    HStack {
                        Text("✅ 净收益")

                        Spacer()

                        Text("值得！")
                            .font(.headline)
                            .foregroundColor(.green)
                    }
                }
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(12)
    }

    // MARK: - Suggestion View
    private var suggestionView: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "lightbulb")

                Text("💡 建议")
                    .font(.headline)

                Spacer()
            }

            Text(viewModel.suggestion)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(12)
    }

    // MARK: - Bottom Buttons
    private var bottomButtons: some View {
        VStack(spacing: 0) {
            Divider()

            HStack(spacing: 12) {
                Button {
                    viewModel.discardComparison()
                } label: {
                    Text("不保存")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(UIColor.secondarySystemGroupedBackground))
                        .foregroundColor(.primary)
                        .cornerRadius(10)
                }

                Button {
                    Task {
                        await viewModel.saveComparison()
                    }
                } label: {
                    Text("保存记录")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .padding()
        }
        .background(Color(UIColor.systemBackground))
    }
}

#Preview {
    NavigationStack {
        let vm = TimerViewModel(
            settingsRepository: SettingsRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext),
            sceneRepository: SceneRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext),
            timeRecordRepository: TimeRecordRepository(modelContext: ModelContext(try! ModelContainer(for: UserSettings.self)).mainContext)
        )
        vm.elapsedTime = 5400 // 1.5小时
        vm.timeCost = 150.0
        vm.savedAmount = "25"
        vm.updateSavedAmount("25")
        return CostComparisonView(viewModel: vm)
    }
}
