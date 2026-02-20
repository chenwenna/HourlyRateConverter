//
//  AboutView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct AboutView: View {
    // MARK: - Body
    var body: some View {
        Form {
            // App信息
            Section {
                VStack(spacing: 16) {
                    Image(systemName: "timer")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)

                    Text(AppConstants.appName)
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("版本 \(AppConstants.appVersion)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
            } header: {
                Text("ℹ️ 关于")
            }

            // 功能介绍
            Section {
                VStack(alignment: .leading, spacing: 12) {
                    featureRow(icon: "timer", title: "时间追踪", description: "记录你在各种场景下花费的时间")
                    Divider()
                    featureRow(icon: "yensign.circle", title: "成本计算", description: "将时间转换为金钱，量化你的时间成本")
                    Divider()
                    featureRow(icon: "chart.bar", title: "统计分析", description: "查看历史记录，分析时间分布")
                    Divider()
                    featureRow(icon: "bell", title: "智能提醒", description: "定时提醒，避免不知不觉浪费时间")
                }
            } header: {
                Text("✨ 核心功能")
            }

            // 隐私政策
            Section {
                Link(destination: URL(string: "https://www.apple.com/privacy/")!) {
                    Label("隐私政策", systemImage: "hand.raised")
                }

                Link(destination: URL(string: "https://www.apple.com/legal/")!) {
                    Label("用户协议", systemImage: "doc.text")
                }
            } header: {
                Text("📄 法律信息")
            }

            // 联系我们
            Section {
                Link(destination: URL(string: "mailto:feedback@example.com")!) {
                    Label("反馈建议", systemImage: "envelope")
                }

                Link(destination: URL(string: "https://apps.apple.com")!) {
                    Label("在App Store评分", systemImage: "star")
                }
            } header: {
                Text("💬 联系我们")
            }

            // 开发团队
            Section {
                HStack {
                    Text("开发团队")
                    Spacer()
                    Text("Claude Code")
                        .foregroundColor(.secondary)
                }
            } header: {
                Text("👥 关于")
            }
        }
        .navigationTitle("关于")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Feature Row
    private func featureRow(icon: String, title: String, description: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
