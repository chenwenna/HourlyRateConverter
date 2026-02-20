//
//  NotificationService.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import UserNotifications
import Foundation

@MainActor
final class NotificationService {
    // MARK: - Singleton
    static let shared = NotificationService()

    // MARK: - Properties
    private var reminderNotificationId: String?

    private init() {}

    // MARK: - Methods

    /// 请求通知权限
    func requestAuthorization() async throws {
        let center = UNUserNotificationCenter.current()

        let granted = try await center.requestAuthorization(options: [
            .alert,
            .sound,
            .badge
        ])

        guard granted else {
            throw NotificationError.authorizationDenied
        }
    }

    /// 检查通知权限
    func checkAuthorizationStatus() async -> UNAuthorizationStatus {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        return settings.authorizationStatus
    }

    /// 安排提醒通知
    func scheduleReminder(
        timeInterval: TimeInterval,
        sceneName: String,
        elapsedTime: TimeInterval,
        timeCost: Double
    ) {
        // 取消之前的提醒
        cancelReminder()

        let content = UNMutableNotificationContent()
        content.title = "时薪提醒"
        content.body = "你已经\(sceneName)了\(formatDuration(elapsedTime))，花费了¥\(String(format: "%.2f", timeCost))！"
        content.sound = .default
        content.badge = 1

        // 添加立即停止按钮
        let stopAction = UNNotificationAction(
            identifier: "STOP_TIMER_ACTION",
            title: "立即停止",
            options: .destructive
        )

        let category = UNNotificationCategory(
            identifier: "TIMER_CATEGORY",
            actions: [stopAction],
            intentIdentifiers: []
        )

        UNUserNotificationCenter.current().setNotificationCategories([category])
        content.categoryIdentifier = "TIMER_CATEGORY"

        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: timeInterval,
            repeats: false
        )

        let identifier = UUID().uuidString
        reminderNotificationId = identifier

        let request = UNNotificationRequest(
            identifier: identifier,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    /// 取消提醒
    func cancelReminder() {
        guard let identifier = reminderNotificationId else { return }

        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [identifier])
        reminderNotificationId = nil
    }

    /// 取消所有待处理的通知
    func cancelAllPendingNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        reminderNotificationId = nil
    }

    /// 清除通知角标
    func clearBadge() {
        UNUserNotificationCenter.current().setBadgeCount(0)
    }

    // MARK: - Private Methods
    private func formatDuration(_ duration: TimeInterval) -> String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60

        if hours > 0 {
            return "\(hours)小时\(minutes)分钟"
        } else {
            return "\(minutes)分钟"
        }
    }
}

// MARK: - NotificationError
enum NotificationError: Error {
    case authorizationDenied
    case schedulingFailed
}
