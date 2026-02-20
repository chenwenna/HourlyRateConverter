//
//  TimerService.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import Combine

@Observable
final class TimerService {
    // MARK: - Properties
    private(set) var isRunning: Bool = false
    private(set) var isPaused: Bool = false
    private(set) var elapsedTime: TimeInterval = 0
    private(set) var startTime: Date?
    private(set) var pausedTime: TimeInterval = 0
    private(set) var currentScene: SceneTemplate?

    private var timer: Timer?
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Publishers
    var elapsedTimePublisher: AnyPublisher<TimeInterval, Never> {
        $elapsedTime.eraseToAnyPublisher()
    }

    // MARK: - Methods

    /// 开始计时
    func start(scene: SceneTemplate) {
        guard !isRunning else { return }

        self.currentScene = scene
        self.startTime = Date()
        self.elapsedTime = 0
        self.pausedTime = 0
        self.isRunning = true
        self.isPaused = false

        startTimer()
    }

    /// 暂停计时
    func pause() {
        guard isRunning, !isPaused else { return }

        isPaused = true
        pausedTime = elapsedTime
        stopTimer()
    }

    /// 继续计时
    func resume() {
        guard isRunning, isPaused else { return }

        isPaused = false
        startTime = Date()  // 重置开始时间
        stopTimer()
        startTimer()
    }

    /// 停止计时
    func stop() -> TimeInterval {
        guard isRunning else { return elapsedTime }

        stopTimer()
        isRunning = false
        isPaused = false

        let finalElapsedTime = elapsedTime
        elapsedTime = 0
        startTime = nil
        pausedTime = 0
        currentScene = nil

        return finalElapsedTime
    }

    /// 重置计时
    func reset() {
        stopTimer()
        isRunning = false
        isPaused = false
        elapsedTime = 0
        startTime = nil
        pausedTime = 0
        currentScene = nil
    }

    // MARK: - Private Methods
    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self, let start = self.startTime else { return }

            if self.isPaused {
                return
            }

            self.elapsedTime = Date().timeIntervalSince(start) + self.pausedTime
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}
