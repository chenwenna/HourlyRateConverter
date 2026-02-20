//
//  TimerViewModel.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftUI
import Combine

@Observable
final class TimerViewModel {
    // MARK: - Dependencies
    private let timerService = TimerService()
    private let costCalculatorService = CostCalculatorService.shared
    private let notificationService = NotificationService.shared
    private let settingsRepository: SettingsRepository
    private let sceneRepository: SceneRepository
    private let timeRecordRepository: TimeRecordRepository

    // MARK: - State
    private(set) var scenes: [SceneTemplate] = []
    var selectedScene: SceneTemplate?
    var elapsedTime: TimeInterval = 0
    var timeCost: Double = 0.0
    var comparisonPhrases: [String] = []
    var savedAmount: String = ""
    var netLoss: Double?
    var suggestion: String = ""
    var showCostComparison: Bool = false
    var isLoading: Bool = false
    var errorMessage: String?

    // MARK: - Computed Properties
    var isRunning: Bool {
        timerService.isRunning
    }

    var isPaused: Bool {
        timerService.isPaused
    }

    var formattedTime: String {
        TimeFormatter.format(elapsedTime)
    }

    var formattedCost: String {
        CurrencyFormatter.format(timeCost)
    }

    var formattedNetLoss: String? {
        guard let loss = netLoss, loss > 0 else { return nil }
        return "¥ \(String(format: "%.2f", loss))"
    }

    var isWorthIt: Bool {
        guard let loss = netLoss else { return true }
        return loss <= 0
    }

    // MARK: - Initialization
    init(
        settingsRepository: SettingsRepository,
        sceneRepository: SceneRepository,
        timeRecordRepository: TimeRecordRepository
    ) {
        self.settingsRepository = settingsRepository
        self.sceneRepository = sceneRepository
        self.timeRecordRepository = timeRecordRepository

        setupBindings()
    }

    // MARK: - Setup
    private func setupBindings() {
        // 监听计时器
        timerService.$elapsedTime
            .sink { [weak self] duration in
                self?.elapsedTime = duration
                self?.updateCost()
            }
            .store(in: &timerService.cancellables)
    }

    // MARK: - Public Methods

    /// 加载场景列表
    func loadScenes() async {
        isLoading = true
        errorMessage = nil

        scenes = await sceneRepository.getAllScenes()

        isLoading = false
    }

    /// 开始计时
    func startTimer(scene: SceneTemplate) {
        timerService.start(scene: scene)
        selectedScene = scene

        scheduleReminderIfNeeded()
        requestNotificationPermissionIfNeeded()
    }

    /// 暂停计时
    func pauseTimer() {
        timerService.pause()
        cancelReminder()
    }

    /// 继续计时
    func resumeTimer() {
        timerService.resume()
        scheduleReminderIfNeeded()
    }

    /// 停止计时并保存记录
    func stopTimer() async {
        let finalDuration = timerService.stop()
        cancelReminder()

        guard let scene = selectedScene else {
            showCostComparison = false
            resetState()
            return
        }

        // 保存记录
        await saveRecord(scene: scene, duration: finalDuration)

        showCostComparison = true
    }

    /// 更新节省金额
    func updateSavedAmount(_ amount: String) {
        savedAmount = amount
        updateNetLoss()
        updateSuggestion()
    }

    /// 放弃当前计时
    func abandonTimer() {
        timerService.reset()
        cancelReminder()
        resetState()
    }

    /// 保存对比结果
    func saveComparison() async {
        // 这里可以保存额外的对比信息
        showCostComparison = false
        resetState()
    }

    /// 不保存对比结果
    func discardComparison() {
        showCostComparison = false
        resetState()
    }

    // MARK: - Private Methods
    private func updateCost() {
        guard let settings = try? settingsRepository.getSettings() else { return }

        let hourlyRate = settings.getCurrentHourlyRate(for: Date())
        timeCost = costCalculatorService.calculateTimeCost(
            duration: elapsedTime,
            hourlyRate: hourlyRate
        )

        comparisonPhrases = costCalculatorService.generateComparisonPhrases(for: timeCost)
    }

    private func updateNetLoss() {
        if let saved = CurrencyFormatter.parse(savedAmount), saved > 0 {
            netLoss = costCalculatorService.calculateNetLoss(
                timeCost: timeCost,
                savedAmount: saved
            )
        } else {
            netLoss = nil
        }
    }

    private func updateSuggestion() {
        suggestion = costCalculatorService.generateSuggestion(netLoss: netLoss)
    }

    private func resetState() {
        selectedScene = nil
        elapsedTime = 0
        timeCost = 0.0
        comparisonPhrases = []
        savedAmount = ""
        netLoss = nil
        suggestion = ""
        showCostComparison = false
    }

    private func requestNotificationPermissionIfNeeded() async {
        let status = await notificationService.checkAuthorizationStatus()

        guard status == .notDetermined else { return }

        do {
            try await notificationService.requestAuthorization()
        } catch {
            print("Failed to request notification authorization: \(error)")
        }
    }

    private func scheduleReminderIfNeeded() {
        guard let scene = selectedScene else { return }
        guard scene.enableReminder else { return }
        guard scene.reminderInterval != .disabled else { return }

        let interval = TimeInterval(scene.reminderInterval.rawValue * 60)

        notificationService.scheduleReminder(
            timeInterval: interval,
            sceneName: scene.name,
            elapsedTime: elapsedTime,
            timeCost: timeCost
        )
    }

    private func cancelReminder() {
        notificationService.cancelReminder()
    }

    private func saveRecord(scene: SceneTemplate, duration: TimeInterval) async {
        let settings = try? settingsRepository.getSettings()

        let record = TimeRecord(
            sceneId: scene.id,
            sceneName: scene.name,
            sceneIcon: scene.iconName
        )

        record.endTime = Date()
        record.duration = Int(duration)
        record.hourlyRate = settings?.getCurrentHourlyRate(for: Date()) ?? 100.0
        record.timeCost = timeCost
        record.savedAmount = CurrencyFormatter.parse(savedAmount)
        record.netLoss = netLoss
        record.suggestion = suggestion
        record.updatedAt = Date()

        do {
            try await timeRecordRepository.save(record)
        } catch {
            print("Failed to save record: \(error)")
            errorMessage = "保存失败，请重试"
        }
    }
}
