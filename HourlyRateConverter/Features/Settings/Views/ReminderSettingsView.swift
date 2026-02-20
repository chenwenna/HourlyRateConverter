//
//  ReminderSettingsView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct ReminderSettingsView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var enableNotifications: Bool = true
    @State private var notificationStatus: UNAuthorizationStatus = .notDetermined
    @State private var selectedInterval: ReminderInterval = .thirtyMinutes

    // MARK: - Body
    var body: some View {
        Form {
            // 通知权限
            Section {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("启用通知")
                            .font(.headline)

                        if notificationStatus == .denied {
                            Text("请在系统设置中开启通知权限")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }

                    Spacer()

                    Toggle("", isOn: $enableNotifications)
                        .disabled(notificationStatus == .denied)

                    if notificationStatus == .denied {
                        Button {
                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                UIApplication.shared.open(url)
                            }
                        } label: {
                            Text("前往设置")
                                .font(.caption)
                        }
                    }
                }
            } header: {
                Text("🔔 通知设置")
            } footer: {
                if notificationStatus == .denied {
                    Text("需要开启通知权限才能使用提醒功能")
                }
            }

            // 提醒间隔
            Section {
                Picker("提醒频率", selection: $selectedInterval) {
                    ForEach(ReminderInterval.allCases) { interval in
                        Text(interval.displayName).tag(interval)
                    }
                }
                .pickerStyle(.menu)
                .disabled(!enableNotifications || selectedInterval == .disabled)
            } header: {
                Text("⏰ 提醒频率")
            } footer: {
                Text("计时过程中会定期发送提醒通知")
            }
        }
        .navigationTitle("提醒设置")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await checkNotificationStatus()
        }
    }

    // MARK: - Methods
    private func checkNotificationStatus() async {
        notificationStatus = await NotificationService.shared.checkAuthorizationStatus()

        if notificationStatus == .authorized {
            // 加载当前设置
            if let settings = try? SettingsRepository(modelContext: modelContext).getSettings() {
                enableNotifications = settings.enableNotifications
                selectedInterval = settings.reminderInterval
            }
        } else if notificationStatus == .denied {
            enableNotifications = false
        }
    }
}

#Preview {
    NavigationStack {
        ReminderSettingsView()
    }
}
