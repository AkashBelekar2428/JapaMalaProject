//
//  HistoryViewModel.swift
//  JapaMala
//
//  Created by Akash Belekar on 24/11/26.
//

import Foundation

struct HistoryViewModel {
    
    let sessions: [JapaSession]
    
    // MARK: - Current Week
    
    private var calendar: Calendar {
        var calendar = Calendar.current
        calendar.firstWeekday = 2 // Monday
        return calendar
    }
    
    private var currentWeekInterval: DateInterval? {
        calendar.dateInterval(
            of: .weekOfYear,
            for: .now
        )
    }
    
    private var currentWeekSessions: [JapaSession] {
        guard let interval = currentWeekInterval else {
            return []
        }
        
        return sessions.filter {
            interval.contains($0.sessionDate)
        }
    }
    
    // MARK: - Statistics
    
    var totalMalas: Int {
        currentWeekSessions.count
    }
    
    var totalChants: Int {
        currentWeekSessions.reduce(0) {
            $0 + $1.chantCount
        }
    }
    
    var weeklyChants: Int {
        totalChants
    }
    
    var weeklyPracticeDays: Int {
        Set(
            currentWeekSessions.map {
                calendar.startOfDay(for: $0.sessionDate)
            }
        ).count
    }
    
    // MARK: - Week Dates
    
    var weekDates: [Date] {
        guard let interval = currentWeekInterval else {
            return []
        }
        
        return (0..<7).compactMap { day in
            calendar.date(
                byAdding: .day,
                value: day,
                to: interval.start
            )
        }
    }
    
    var weekDateRange: String {
        guard let firstDay = weekDates.first,
              let lastDay = weekDates.last else {
            return ""
        }
        
        let start = firstDay.formatted(
            .dateTime.day().month(.abbreviated)
        )
        
        let end = lastDay.formatted(
            .dateTime.day().month(.abbreviated)
        )
        
        return "\(start) - \(end)"
    }
    
    // MARK: - Daily Chant Count
    
    func dailyChantCount(on date: Date) -> Int {
        let targetDay = calendar.startOfDay(for: date)
        
        return currentWeekSessions
            .filter {
                calendar.startOfDay(for: $0.sessionDate) == targetDay
            }
            .reduce(0) {
                $0 + $1.chantCount
            }
    }
    
    var highestDailyChantCount: Int {
        max(
            weekDates.map {
                dailyChantCount(on: $0)
            }.max() ?? 0,
            1
        )
    }
    
    // MARK: - Weekday
    
    func weekdayLabel(for date: Date) -> String {
        date.formatted(.dateTime.weekday(.narrow))
    }
    
    func isToday(_ date: Date) -> Bool {
        calendar.isDateInToday(date)
    }
}
