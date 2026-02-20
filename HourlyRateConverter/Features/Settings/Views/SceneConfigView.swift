//
//  SceneConfigView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct SceneConfigView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    // MARK: - Properties
    let scene: SceneTemplate
    let isNew: Bool

    // MARK: - State
    @State private var sceneName: String
    @State private var selectedIcon: String
    @State private var selectedTimingMode: TimingMode
    @State private var showRealtimeCost: Bool
    @State private var enableCostComparison: Bool
    @State private var warningThreshold: String
    @State private var enableReminder: Bool
    @State private var selectedReminderInterval: ReminderInterval
    @State private var comparisonPhrases: [String]

    // MARK: - Initialization
    init(scene: SceneTemplate, isNew: Bool = false) {
        self.scene = scene
        self.isNew = isNew
        self._sceneName = State(initialValue: scene.name)
        self._selectedIcon = State(initialValue: scene.iconName)
        self._selectedTimingMode = State(initialValue: scene.timingMode)
        self._showRealtimeCost = State(initialValue: scene.showRealtimeCost)
        self._enableCostComparison = State(initialValue: scene.enableCostComparison)
        self._warningThreshold = State(initialValue: String(scene.warningThreshold))
        self._enableReminder = State(initialValue: scene.enableReminder)
        self._selectedReminderInterval = State(initialValue: scene.reminderInterval)
        self._comparisonPhrases = State(initialValue: scene.comparisonPhrases)
    }

    // MARK: - Body
    var body: some View {
        Form {
            // 基本信息
            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text("场景名称")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    TextField("输入场景名称", text: $sceneName)
                        .textFieldStyle(.roundedBorder)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("选择图标")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    iconPicker
                }
            } header: {
                Text("📝 基本信息")
            }

            // 计时模式
            Section {
                Picker("计时模式", selection: $selectedTimingMode) {
                    ForEach(TimingMode.allCases) { mode in
                        Text(mode.displayName).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
            } header: {
                Text("⏱️ 计时模式")
            }

            // 成本计算选项
            Section {
                Toggle("显示实时成本", isOn: $showRealtimeCost)
                Toggle("启用成本对比", isOn: $enableCostComparison)

                if showRealtimeCost {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("警告阈值（分钟）")
                        TextField("60", text: $warningThreshold)
                            .keyboardType(.numberPad)
                    }
                }
            } header: {
                Text("💰 成本计算选项")
            }

            // 提醒设置
            Section {
                Toggle("启用提醒", isOn: $enableReminder)

                if enableReminder {
                    Picker("提醒频率", selection: $selectedReminderInterval) {
                        ForEach(ReminderInterval.allCases) { interval in
                            Text(interval.displayName).tag(interval)
                        }
                    }
                    .pickerStyle(.menu)
                }
            } header: {
                Text("🔔 提醒设置")
            }

            // 对比文案
            if enableCostComparison {
                Section {
                    ForEach(comparisonPhrases.indices, id: \.self) { index in
                        HStack {
                            Text(comparisonPhrases[index])
                            Spacer()
                            Button {
                                comparisonPhrases.remove(at: index)
                            } label: {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                        }
                    }

                    Button("添加自定义文案") {
                        comparisonPhrases.append("新文案")
                    }
                } header: {
                    Text("📝 对比文案")
                }
            }

            // 保存按钮
            Section {
                Button(isNew ? "创建场景" : "保存修改") {
                    saveScene()
                }
                .disabled(sceneName.isEmpty)
            }
        }
        .navigationTitle(isNew ? "新建场景" : "编辑场景")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Icon Picker
    private var iconPicker: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
            ForEach(PresetScenes.availableIcons, id: \.self) { icon in
                Button {
                    selectedIcon = icon
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(selectedIcon == icon ? Color.blue : Color(UIColor.secondarySystemGroupedBackground))
                            .frame(width: 50, height: 50)

                        Image(systemName: icon)
                            .font(.system(size: 20))
                            .foregroundColor(selectedIcon == icon ? .white : .primary)
                    }
                }
            }
        }
    }

    // MARK: - Methods
    private func saveScene() {
        let repository = SceneRepository(modelContext: modelContext)

        scene.name = sceneName
        scene.iconName = selectedIcon
        scene.timingMode = selectedTimingMode
        scene.showRealtimeCost = showRealtimeCost
        scene.enableCostComparison = enableCostComparison
        scene.warningThreshold = Int(warningThreshold) ?? 60
        scene.enableReminder = enableReminder
        scene.reminderInterval = selectedReminderInterval
        scene.comparisonPhrases = comparisonPhrases

        if isNew {
            try? repository.save(scene)
        } else {
            try? repository.update(scene)
        }

        dismiss()
    }
}

#Preview {
    NavigationStack {
        SceneConfigView(scene: SceneTemplate(name: "新场景", iconName: "star"))
    }
}
