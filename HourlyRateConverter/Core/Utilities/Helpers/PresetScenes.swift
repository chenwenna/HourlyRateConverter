//
//  PresetScenes.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation

final class PresetScenes {

    /// 默认场景
    static func defaultScenes() -> [SceneTemplate] {
        return [
            SceneTemplate(name: "刷短视频", iconName: "iphone", sortOrder: 0),
            SceneTemplate(name: "等人", iconName: "clock", sortOrder: 1),
            SceneTemplate(name: "购物", iconName: "cart", sortOrder: 2),
            SceneTemplate(name: "工作", iconName: "briefcase", sortOrder: 3),
            SceneTemplate(name: "学习", iconName: "book", sortOrder: 4),
            SceneTemplate(name: "运动", iconName: "figure.run", sortOrder: 5)
        ]
    }

    /// 可选的图标列表
    static let availableIcons: [String] = [
        "iphone",
        "clock",
        "cart",
        "briefcase",
        "book",
        "figure.run",
        "film",
        "gamecontroller",
        "hamburger",
        "house",
        "phone",
        "bed.double",
        "car",
        "airplane",
        "star",
        "pencil",
        "music.note",
        "paintbrush",
        "camera",
        "tv",
        "game"
    ]
}
