//
//  StatisticsView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct StatisticsView: View {
    // MARK: - State
    @State private var selectedPeriod: Period = .today

    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 周期选择器
                    periodPicker

                    // 概览卡片
                    overviewCard

                    // 历史记录
                    historySection
                }
                .padding()
            }
            .navigationTitle("数据统计")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Period Picker
    private var periodPicker: some View {
        Picker("", selection: $selectedPeriod) {
            ForEach(Period.allCases) { period in
                Text(period.displayName).tag(period)
            }
        }
        .pickerStyle(.segmented)
    }

    // MARK: - Overview Card
    private var overviewCard: some View {
        VStack(spacing: 16) {
            Text("📊 \(selectedPeriod.displayName)概览")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 16) {
                VStack(spacing: 8) {
                    Text("总耗时")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("0h 0m")
                        .font(.title3)
                        .fontWeight(.bold)
                        .monospacedDigit()
                }
                .frame(maxWidth: .infinity)

                Divider()

                VStack(spacing: 8) {
                    Text("总成本")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("¥ 0.00")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.orange)
                        .monospacedDigit()
                }
                .frame(maxWidth: .infinity)
            }

            Divider()

            HStack(spacing: 16) {
                VStack(spacing: 8) {
                    Text("场景数")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("0")
                        .font(.title3)
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity)

                VStack(spacing: 8) {
                    Text("记录数")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("0")
                        .font(.title3)
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(12)
    }

    // MARK: - History Section
    private var historySection: some View {
        VStack(spacing: 16) {
            HStack {
                Text("历史记录")
                    .font(.headline)

                Spacer()

                Button {
                    // 查看所有历史记录（待实现）
                } label: {
                    Text("查看全部")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if true {
                // 有记录时显示
                emptyStateView
            }
        }
    }

    // MARK: - Empty State View
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "clock.arrow.circlepath")
                .font(.system(size: 48))
                .foregroundColor(.gray)

            Text("暂无记录")
                .font(.subheadline)
                .foregroundColor(.gray)

            Text("开始计时后会显示记录")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(40)
    }
}

// MARK: - Period Enum
enum Period: CaseIterable, Identifiable {
    case today
    case thisWeek
    case thisMonth
    case thisYear
    case all

    var id: Self { self }

    var displayName: String {
        switch self {
        case .today:
            return "今日"
        case .thisWeek:
            return "本周"
        case .thisMonth:
            return "本月"
        case .thisYear:
            return "本年"
        case .all:
            return "全部"
        }
    }
}

#Preview {
    StatisticsView()
}
