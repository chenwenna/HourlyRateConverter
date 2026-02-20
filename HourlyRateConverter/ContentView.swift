//
//  ContentView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct ContentView: View {
    // MARK: - State
    @State private var selectedTab: Tab = .timer

    // MARK: - Body
    var body: some View {
        TabView(selection: $selectedTab) {
            TimerView()
                .tabItem {
                    Label("计时", systemImage: "timer")
                }
                .tag(Tab.timer)

            StatisticsView()
                .tabItem {
                    Label("统计", systemImage: "chart.bar")
                }
                .tag(Tab.statistics)

            SettingsView()
                .tabItem {
                    Label("设置", systemImage: "gearshape")
                }
                .tag(Tab.settings)
        }
    }
}

// MARK: - Tab Enum
enum Tab: CaseIterable {
    case timer
    case statistics
    case settings
}

#Preview {
    ContentView()
}
