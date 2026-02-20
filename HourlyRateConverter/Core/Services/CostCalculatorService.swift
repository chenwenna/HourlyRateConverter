//
//  CostCalculatorService.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation

final class CostCalculatorService {

    // MARK: - Singleton
    static let shared = CostCalculatorService()

    private init() {}

    // MARK: - Methods

    /// 计算时间成本
    func calculateTimeCost(duration: TimeInterval, hourlyRate: Double) -> Double {
        let hours = duration / 3600.0
        return hours * hourlyRate
    }

    /// 计算净损失
    func calculateNetLoss(timeCost: Double, savedAmount: Double?) -> Double? {
        guard let saved = savedAmount else { return nil }
        return timeCost - saved
    }

    /// 计算真实总成本
    func calculateTrueTotalCost(originalPrice: Double?, timeCost: Double, savedAmount: Double?) -> Double? {
        guard let original = originalPrice, let saved = savedAmount else { return nil }
        return original + timeCost - saved
    }

    /// 生成建议
    func generateSuggestion(netLoss: Double?) -> String {
        guard let loss = netLoss, loss > 0 else {
            return "这次的时间投入是值得的～"
        }

        let suggestions = [
            "下次可以直接做了，省得折腾～",
            "时间比金钱更宝贵，注意控制～",
            "这个时间可以做更有意义的事～",
            "适当节省时间，提高效率～",
            "别为了省小钱花太多时间～"
        ]

        return suggestions.randomElement() ?? suggestions[0]
    }

    /// 生成对比文案
    func generateComparisonPhrases(for cost: Double) -> [String] {
        var phrases: [String] = []

        // 奶茶参考（15元/杯）
        let milkTeaCount = Int(cost / 15.0)
        if milkTeaCount > 0 {
            phrases.append("买\(milkTeaCount)杯奶茶 🥤")
        }

        // 电影参考（50元/部）
        let movieCount = Int(cost / 50.0)
        if movieCount > 0 {
            phrases.append("看\(movieCount)部电影 🎬")
        }

        // 火锅参考（100元/顿）
        let hotpotCount = Int(cost / 100.0)
        if hotpotCount > 0 {
            phrases.append("吃\(hotpotCount)顿火锅 🍲")
        }

        // 任务参考（30元/个）
        let taskCount = Int(cost / 30.0)
        if taskCount > 0 {
            phrases.append("完成\(taskCount)个任务 💼")
        }

        // 饭钱参考（50元/顿）
        let mealCount = Int(cost / 50.0)
        if mealCount > 0 {
            phrases.append("赚回\(mealCount)顿饭钱 🍽️")
        }

        return phrases
    }
}
