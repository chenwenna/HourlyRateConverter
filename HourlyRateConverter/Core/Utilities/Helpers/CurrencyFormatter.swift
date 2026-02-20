//
//  CurrencyFormatter.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation

final class CurrencyFormatter {

    /// 格式化金额为货币形式
    static func format(_ amount: Double, symbol: String = "¥") -> String {
        return symbol + String(format: "%.2f", amount)
    }

    /// 格式化金额（整数）
    static func formatInteger(_ amount: Double, symbol: String = "¥") -> String {
        return symbol + String(format: "%.0f", amount)
    }

    /// 格式化时薪
    static func formatHourlyRate(_ rate: Double, symbol: String = "¥") -> String {
        return format(rate, symbol: symbol) + "/小时"
    }

    /// 从字符串解析金额
    static func parse(_ string: String) -> Double? {
        // 移除所有非数字字符（除了小数点和负号）
        let filtered = string.replacingOccurrences(
            of: "[^0-9.-]",
            with: "",
            options: .regularExpression
        )

        return Double(filtered)
    }
}
