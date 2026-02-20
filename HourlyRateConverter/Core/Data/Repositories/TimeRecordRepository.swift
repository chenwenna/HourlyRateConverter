//
//  TimeRecordRepository.swift
//  HourlyRateConverter
//
//  Created by User on 2026/02/20.
//

import Foundation
import SwiftData

@MainActor
final class TimeRecordRepository {
    // MARK: - Properties
    private let modelContext: ModelContext

    // MARK: - Initializer
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - Methods
    func getAllRecords() async -> [TimeRecord] {
        let descriptor = FetchDescriptor<TimeRecord>(
            sortBy: [SortDescriptor(\.startTime, order: .reverse)]
        )
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            print("Error fetching records: \(error)")
            return []
        }
    }

    func getRecords(for date: Date) async -> [TimeRecord] {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) ?? date

        let descriptor = FetchDescriptor<TimeRecord>(
            predicate: #Predicate { record in
                record.startTime >= startOfDay && record.startTime < endOfDay
            },
            sortBy: [SortDescriptor(\.startTime, order: .reverse)]
        )

        do {
            return try modelContext.fetch(descriptor)
        } catch {
            print("Error fetching records: \(error)")
            return []
        }
    }

    func getRecords(forDateRange startDate: Date, endDate: Date) async -> [TimeRecord] {
        let descriptor = FetchDescriptor<TimeRecord>(
            predicate: #Predicate { record in
                record.startTime >= startDate && record.startTime <= endDate
            },
            sortBy: [SortDescriptor(\.startTime, order: .reverse)]
        )

        do {
            return try modelContext.fetch(descriptor)
        } catch {
            print("Error fetching records: \(error)")
            return []
        }
    }

    func getRecords(for sceneId: UUID) async -> [TimeRecord] {
        let descriptor = FetchDescriptor<TimeRecord>(
            predicate: #Predicate { $0.sceneId == sceneId },
            sortBy: [SortDescriptor(\.startTime, order: .reverse)]
        )

        do {
            return try modelContext.fetch(descriptor)
        } catch {
            print("Error fetching records: \(error)")
            return []
        }
    }

    func getRecord(by id: UUID) throws -> TimeRecord {
        let descriptor = FetchDescriptor<TimeRecord>(
            predicate: #Predicate { $0.id == id }
        )
        let records = try modelContext.fetch(descriptor)

        guard let record = records.first else {
            throw RepositoryError.notFound
        }

        return record
    }

    func save(_ record: TimeRecord) throws {
        record.updatedAt = Date()
        modelContext.insert(record)
        try modelContext.save()
    }

    func update(_ record: TimeRecord) throws {
        record.updatedAt = Date()
        try modelContext.save()
    }

    func delete(_ record: TimeRecord) throws {
        modelContext.delete(record)
        try modelContext.save()
    }

    func deleteAll() throws {
        let descriptor = FetchDescriptor<TimeRecord>()
        let records = try modelContext.fetch(descriptor)

        for record in records {
            modelContext.delete(record)
        }

        try modelContext.save()
    }

    // MARK: - Statistics
    func getTotalCost(for date: Date) async -> Double {
        let records = await getRecords(for: date)
        return records.reduce(0) { $0 + $1.timeCost }
    }

    func getTotalDuration(for date: Date) async -> TimeInterval {
        let records = await getRecords(for: date)
        return records.reduce(0) { $0 + TimeInterval($1.duration) }
    }

    func getRecordsByScene(for date: Date) async -> [UUID: [TimeRecord]] {
        let records = await getRecords(for: date)
        var grouped: [UUID: [TimeRecord]] = [:]

        for record in records {
            if grouped[record.sceneId] == nil {
                grouped[record.sceneId] = []
            }
            grouped[record.sceneId]?.append(record)
        }

        return grouped
    }
}
