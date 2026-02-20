//
//  UserSettings.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftData

@Model
final class UserSettings {
    // MARK: - Properties
    var id: UUID
    var hourlyRate: Double                    // 默认时薪
    var enableSegmentedRate: Bool              // 是否启用分段时薪
    var weekdayRate: Double                   // 工作日时薪
    var weekendRate: Double                   // 周末时薪
    var enableNotifications: Bool              // 启用通知
    var reminderInterval: ReminderInterval    // 提醒间隔
    var warningThreshold: Int                 // 警告阈值（分钟）
    var theme: AppTheme                       // 主题
    var createdAt: Date
    var updatedAt: Date

    // MARK: - Initializer
    init(hourlyRate: Double = 100.0) {
        self.id = UUID()
        self.hourlyRate = hourlyRate
        self.enableSegmentedRate = false
        self.weekdayRate = hourlyRate
        self.weekendRate = hourlyRate
        self.enableNotifications = true
        self.reminderInterval = .thirtyMinutes
        self.warningThreshold = 60
        self.theme = .light
        self.createdAt = Date()
        self.updatedAt = Date()
    }

    // MARK: - Methods
    func getCurrentHourlyRate(for date: Date = Date()) -> Double {
        if enableSegmentedRate {
            let calendar = Calendar.current
            let weekday = calendar.component(.weekday, from: date)

            // 周六(7) 和 周日(1) 使用周末时薪
            if weekday == 7 || weekday == 1 {
                return weekendRate
            } else {
                return weekdayRate
            }
        }
        return hourlyRate
    }
}

// MARK: - ReminderInterval
enum ReminderInterval: Int, CaseIterable, Codable, Identifiable {
    case disabled = 0
    case fifteenMinutes = 15
    case thirtyMinutes = 30
    case sixtyMinutes = 60

    var id: Int { rawValue }

    var displayName: String {
        switch self {
        case .disabled:
            return "关闭"
        case .fifteenMinutes:
            return "15分钟"
        case .thirtyMinutes:
            return "30分钟"
        case .sixtyMinutes:
            return "60分钟"
        }
    }
}

// MARK: - AppTheme
enum AppTheme: String, CaseIterable, Codable, Identifiable {
    case light
    case dark
    case auto

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .light:
            return "浅色"
        case .dark:
            return "深色"
        case .auto:
            return "跟随系统"
        }
    }
}
