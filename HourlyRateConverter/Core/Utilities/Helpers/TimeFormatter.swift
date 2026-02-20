//
//  TimeFormatter.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation

final class TimeFormatter {

    /// 格式化时间为 HH:MM:SS
    static func format(_ duration: TimeInterval) -> String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60
        let seconds = Int(duration) % 60

        if hours > 0 {
            return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
        } else {
            return String(format: "%02d:%02d", minutes, seconds)
        }
    }

    /// 格式化时间为 HH小时 MM分钟
    static func formatReadable(_ duration: TimeInterval) -> String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60

        if hours > 0 {
            return "\(hours)小时\(minutes)分钟"
        } else {
            return "\(minutes)分钟"
        }
    }

    /// 格式化短时间（用于显示）
    static func formatShort(_ duration: TimeInterval) -> String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }

    /// 格式化时间间隔
    static func formatInterval(_ startDate: Date, _ endDate: Date) -> String {
        let duration = endDate.timeIntervalSince(startDate)
        return formatReadable(duration)
    }
}
