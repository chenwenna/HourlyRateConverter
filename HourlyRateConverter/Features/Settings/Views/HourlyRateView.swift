//
//  HourlyRateView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct HourlyRateView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var hourlyRate: String = "100.00"
    @State private var enableSegmentedRate: Bool = false
    @State private var weekdayRate: String = "120.00"
    @State private var weekendRate: String = "80.00"
    @State private var useCalculator: Bool = false
    @State private var monthlySalary: String = "20000"
    @State private var workingDays: String = "22"
    @State private var workingHours: String = "8"
    @State private var calculatedRate: Double = 0.0

    // MARK: - Focus State
    @FocusState private var isInputFocused: Bool

    // MARK: - Body
    var body: some View {
        Form {
            // 时薪设置
            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text("默认时薪")
                        .font(.headline)

                    HStack {
                        Text("¥")

                        TextField("0.00", text: $hourlyRate)
                            .keyboardType(.decimalPad)
                            .focused($isInputFocused)
                    }
                }

                Toggle("启用分段时薪", isOn: $enableSegmentedRate)

                if enableSegmentedRate {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("工作日时薪")
                        HStack {
                            Text("¥")
                            TextField("0.00", text: $weekdayRate)
                                .keyboardType(.decimalPad)
                        }
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("周末时薪")
                        HStack {
                            Text("¥")
                            TextField("0.00", text: $weekendRate)
                                .keyboardType(.decimalPad)
                        }
                    }
                }
            } header: {
                Text("💰 默认时薪")
            } footer: {
                Text("设置你的时薪，用于计算时间成本")
            }

            // 薪资反推计算器
            Section {
                Toggle("使用薪资反推计算器", isOn: $useCalculator)

                if useCalculator {
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("月薪")
                            TextField("20000", text: $monthlySalary)
                                .keyboardType(.numberPad)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("每月工作日")
                            TextField("22", text: $workingDays)
                                .keyboardType(.numberPad)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("每日工作时长（小时）")
                            TextField("8", text: $workingHours)
                                .keyboardType(.numberPad)
                        }

                        Divider()

                        HStack {
                            Text("→ 你的时薪：")

                            Spacer()

                            Text(CurrencyFormatter.formatHourlyRate(calculatedRate))
                                .font(.headline)
                                .foregroundColor(.orange)
                        }

                        Button("应用到时薪设置") {
                            hourlyRate = String(format: "%.2f", calculatedRate)
                            enableSegmentedRate = false
                            useCalculator = false
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(calculatedRate <= 0)
                    }
                    .onChange(of: monthlySalary) { _, _ in calculateRate() }
                    .onChange(of: workingDays) { _, _ in calculateRate() }
                    .onChange(of: workingHours) { _, _ in calculateRate() }
                }
            } header: {
                Text("🧮 薪资反推计算器")
            } footer: {
                Text("输入你的薪资，自动计算时薪")
            }

            // 保存按钮
            Section {
                Button("保存设置") {
                    saveSettings()
                }
                .disabled(!canSave)
            }
        }
        .navigationTitle("时薪设置")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Methods
    private func calculateRate() {
        guard let salary = Double(monthlySalary),
              let days = Double(workingDays),
              let hours = Double(workingHours),
              days > 0, hours > 0 else {
            calculatedRate = 0.0
            return
        }

        calculatedRate = salary / (days * hours)
    }

    private func saveSettings() {
        let repository = SettingsRepository(modelContext: modelContext)

        if let settings = try? repository.getSettings() {
            settings.hourlyRate = Double(hourlyRate) ?? 100.0
            settings.enableSegmentedRate = enableSegmentedRate
            settings.weekdayRate = Double(weekdayRate) ?? settings.hourlyRate
            settings.weekendRate = Double(weekendRate) ?? settings.hourlyRate

            try? repository.update(settings)
        }
    }

    // MARK: - Computed Properties
    private var canSave: Bool {
        guard let rate = Double(hourlyRate), rate > 0 else {
            return false
        }

        if enableSegmentedRate {
            guard let weekday = Double(weekdayRate), weekday > 0,
                  let weekend = Double(weekendRate), weekend > 0 else {
                return false
            }
        }

        return true
    }
}

#Preview {
    NavigationStack {
        HourlyRateView()
    }
}
