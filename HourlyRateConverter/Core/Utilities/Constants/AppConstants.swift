//
//  AppConstants.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation

final class AppConstants {

    // MARK: - App Info
    static let appName = "时薪转换器"
    static let appVersion = "1.0.0"

    // MARK: - Defaults
    static let defaultHourlyRate: Double = 100.0
    static let defaultWarningThreshold: Int = 60  // 分钟
    static let defaultReminderInterval: ReminderInterval = .thirtyMinutes

    // MARK: - Comparison Phrases
    static let defaultComparisonPhrases = [
        "买3杯奶茶 🥤",
        "看半部电影 🎬",
        "完成1个任务 💼",
        "赚回一顿饭 🍽️"
    ]

    // MARK: - Suggestions
    static let defaultSuggestions = [
        "下次可以直接做了，省得折腾～",
        "时间比金钱更宝贵，注意控制～",
        "这个时间可以做更有意义的事～",
        "适当节省时间，提高效率～",
        "别为了省小钱花太多时间～"
    ]

    // MARK: - Cost References
    static let milkTeaPrice: Double = 15.0
    static let moviePrice: Double = 50.0
    static let hotpotPrice: Double = 100.0
    static let taskPrice: Double = 30.0
    static let mealPrice: Double = 50.0
}
