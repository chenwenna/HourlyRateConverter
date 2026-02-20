//
//  SceneRow.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct SceneRow: View {
    // MARK: - Properties
    let scene: SceneTemplate

    // MARK: - Body
    var body: some View {
        HStack(spacing: 12) {
            // 图标
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconBackgroundColor)
                    .frame(width: 44, height: 44)

                Image(systemName: scene.iconName)
                    .font(.system(size: 20))
                    .foregroundColor(iconForegroundColor)
            }

            // 名称和模式
            VStack(alignment: .leading, spacing: 4) {
                Text(scene.name)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text(scene.timingMode.displayName)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // 编辑按钮
            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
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
    List {
        SceneRow(scene: SceneTemplate(name: "刷短视频", iconName: "iphone"))
        SceneRow(scene: SceneTemplate(name: "等人", iconName: "clock"))
        SceneRow(scene: SceneTemplate(name: "购物", iconName: "cart"))
    }
}
