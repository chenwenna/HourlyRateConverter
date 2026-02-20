//
//  SceneManagementView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct SceneManagementView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var scenes: [SceneTemplate] = []
    @State private var showingAddScene = false
    @State private var editingScene: SceneTemplate?

    // MARK: - Body
    var body: some View {
        List {
            ForEach(scenes) { scene in
                NavigationLink {
                    SceneConfigView(scene: scene)
                } label: {
                    SceneRow(scene: scene)
                }
            }
            .onDelete(perform: deleteScenes)
            .onMove(perform: moveScenes)
        }
        .navigationTitle("场景管理")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showingAddScene = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(item: $editingScene) { scene in
            SceneConfigView(scene: scene)
        }
        .sheet(isPresented: $showingAddScene) {
            let newScene = SceneTemplate(name: "新场景", iconName: "star", sortOrder: scenes.count)
            SceneConfigView(scene: newScene, isNew: true)
        }
        .task {
            await loadScenes()
        }
    }

    // MARK: - Methods
    private func loadScenes() async {
        let repository = SceneRepository(modelContext: modelContext)
        scenes = await repository.getAllScenes()
    }

    private func deleteScenes(at offsets: IndexSet) {
        let repository = SceneRepository(modelContext: modelContext)

        for index in offsets {
            let scene = scenes[index]
            try? repository.delete(scene)
        }

        scenes.remove(atOffsets: offsets)
    }

    private func moveScenes(from source: IndexSet, to destination: Int) {
        let repository = SceneRepository(modelContext: modelContext)

        scenes.move(fromOffsets: source, toOffset: destination)

        // 更新排序
        for (index, scene) in scenes.enumerated() {
            scene.sortOrder = index
        }

        try? repository.reorderScenes(scenes)
    }
}

#Preview {
    NavigationStack {
        SceneManagementView()
    }
}
