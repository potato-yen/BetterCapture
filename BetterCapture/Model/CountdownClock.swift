//
//  CountdownClock.swift
//  BetterCapture
//

import Foundation

/// The time left before a recording starts, see ``CountdownDuration``.
struct CountdownClock {
    let duration: TimeInterval
    private let endsAt: Date

    init(duration: TimeInterval, startedAt: Date = .now) {
        self.duration = duration
        self.endsAt = startedAt.addingTimeInterval(duration)
    }

    func remaining(at date: Date = .now) -> TimeInterval {
        max(0, endsAt.timeIntervalSince(date))
    }

    func isFinished(at date: Date = .now) -> Bool {
        remaining(at: date) == 0
    }

    /// The whole seconds left as shown to the user: 3, 2, 1, then 0 once finished
    func secondsLeft(at date: Date = .now) -> Int {
        Int(remaining(at: date).rounded(.up))
    }

    /// The share of the countdown left, from 1 at the start down to 0
    func fractionLeft(at date: Date = .now) -> Double {
        guard duration > 0 else { return 0 }
        return remaining(at: date) / duration
    }
}
