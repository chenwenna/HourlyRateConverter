//
//  SceneTemplate.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftData

@Model
final class SceneTemplate {
    // MARK: - Properties
    var id: UUID
    var name: String                         // 场景名称
    var iconName: String                     // 图标名称
    var timingMode: TimingMode               // 计时模式
    var showRealtimeCost: Bool               // 显示实时成本
    var enableCostComparison: Bool            // 启用成本对比
    var warningThreshold: Int                 // 警告阈值（分钟）
    var enableReminder: Bool                 // 启用提醒
    var reminderInterval: ReminderInterval    // 提醒间隔
    var comparisonPhrases: [String]          // 对比文案库
    var sortOrder: Int                       // 排序序号
    var createdAt: Date
    var updatedAt: Date

    // MARK: - Initializer
    init(name: String, iconName: String, sortOrder: Int = 0) {
        self.id = UUID()
        self.name = name
        self.iconName = iconName
        self.timingMode = .realtime
        self.showRealtimeCost = true
        self.enableCostComparison = false
        self.warningThreshold = 60
        self.enableReminder = true
        self.reminderInterval = .thirtyMinutes
        self.comparisonPhrases = []
        self.sortOrder = sortOrder
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}

// MARK: - TimingMode
enum TimingMode: String, CaseIterable, Codable, Identifiable {
    case realtime      // 实时计时
    case manual        // 手动输入

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .realtime:
            return "实时计时"
        case .manual:
            return "手动输入"
        }
    }
}
