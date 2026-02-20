//
//  TimeRecord.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftData

@Model
final class TimeRecord {
    // MARK: - Properties
    var id: UUID
    var sceneId: UUID                        // 场景ID
    var sceneName: String                    // 场景名称（快照）
    var sceneIcon: String                    // 场景图标（快照）
    var startTime: Date                      // 开始时间
    var endTime: Date?                       // 结束时间
    var duration: Int                        // 持续时间（秒）
    var hourlyRate: Double                    // 使用的时薪（快照）
    var timeCost: Double                     // 时间成本
    var savedAmount: Double?                 // 节省金额
    var netLoss: Double?                     // 净损失
    var suggestion: String?                  // 建议
    var note: String?                         // 备注
    var createdAt: Date
    var updatedAt: Date

    // MARK: - Initializer
    init(sceneId: UUID, sceneName: String, sceneIcon: String) {
        self.id = UUID()
        self.sceneId = sceneId
        self.sceneName = sceneName
        self.sceneIcon = sceneIcon
        self.startTime = Date()
        self.endTime = nil
        self.duration = 0
        self.hourlyRate = 100.0
        self.timeCost = 0.0
        self.savedAmount = nil
        self.netLoss = nil
        self.suggestion = nil
        self.note = nil
        self.createdAt = Date()
        self.updatedAt = Date()
    }

    // MARK: - Computed Properties
    var isCompleted: Bool {
        endTime != nil
    }

    var formattedDuration: String {
        let hours = duration / 3600
        let minutes = (duration % 3600) / 60
        let seconds = duration % 60

        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, minutes, seconds)
        } else if minutes > 0 {
            return String(format: "%d:%02d", minutes, seconds)
        } else {
            return String(format: "%d秒", seconds)
        }
    }

    var formattedTimeCost: String {
        String(format: "¥%.2f", timeCost)
    }
}
