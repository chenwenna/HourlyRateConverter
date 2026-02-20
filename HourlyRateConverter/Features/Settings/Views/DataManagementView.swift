//
//  DataManagementView.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import SwiftUI

struct DataManagementView: View {
    // MARK: - Environment
    @Environment(\.modelContext) private var modelContext

    // MARK: - State
    @State private var showingDeleteAlert = false
    @State private var showingExportSheet = false

    // MARK: - Body
    var body: some View {
        Form {
            // 数据导出
            Section {
                NavigationLink {
                    ExportOptionsView()
                } label: {
                    Label("导出数据", systemImage: "square.and.arrow.up")
                }
            } header: {
                Text("📤 导出")
            }

            // 数据删除
            Section {
                Button(role: .destructive) {
                    showingDeleteAlert = true
                } label: {
                    Label("删除所有记录", systemImage: "trash")
                }
            } header: {
                Text("🗑️ 删除")
            } footer: {
                Text("此操作将永久删除所有时间记录，无法恢复")
            }
        }
        .navigationTitle("数据管理")
        .navigationBarTitleDisplayMode(.inline)
        .alert("确认删除", isPresented: $showingDeleteAlert) {
            Button("取消", role: .cancel) { }
            Button("删除", role: .destructive) {
                deleteAllRecords()
            }
        } message: {
            Text("确定要删除所有时间记录吗？此操作无法撤销。")
        }
    }

    // MARK: - Methods
    private func deleteAllRecords() {
        let repository = TimeRecordRepository(modelContext: modelContext)
        try? repository.deleteAll()
    }
}

#Preview {
    NavigationStack {
        DataManagementView()
    }
}

// MARK: - ExportOptionsView
struct ExportOptionsView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            Section {
                Button {
                    // 导出CSV
                    dismiss()
                } label: {
                    Label("导出为 CSV", systemImage: "doc.text")
                }

                Button {
                    // 导出JSON
                    dismiss()
                } label: {
                    Label("导出为 JSON", systemImage: "doc.plaintext")
                }
            } header: {
                Text("选择导出格式")
            } footer: {
                Text("导出的数据将包含所有时间记录")
            }
        }
        .navigationTitle("导出数据")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ExportOptionsView()
    }
}
