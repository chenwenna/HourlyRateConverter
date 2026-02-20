//
//  SceneCard.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct SceneCard: View {
    // MARK: - Properties
    let scene: SceneTemplate

    // MARK: - Body
    var body: some View {
        HStack(spacing: 16) {
            // 图标
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(iconBackgroundColor)
                    .frame(width: 56, height: 56)

                Image(systemName: scene.iconName)
                    .font(.system(size: 24))
                    .foregroundColor(iconForegroundColor)
            }

            // 文字
            VStack(alignment: .leading, spacing: 4) {
                Text(scene.name)
                    .font(.headline)

                Text(scene.timingMode.displayName)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // 箭头
            Image(systemName: "chevron.right")
                .font(.system(size: 16))
                .foregroundColor(.secondary)
        }
        .padding(16)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(12)
    }

    // MARK: - Computed Properties
    private var iconBackgroundColor: Color {
        Color.blue.opacity(0.1)
    }

    private var iconForegroundColor: Color {
        .blue
    }
}

#Preview {
    VStack(spacing: 12) {
        SceneCard(scene: SceneTemplate(name: "刷短视频", iconName: "iphone"))
        SceneCard(scene: SceneTemplate(name: "等人", iconName: "clock"))
        SceneCard(scene: SceneTemplate(name: "购物", iconName: "cart"))
    }
    .padding()
}
