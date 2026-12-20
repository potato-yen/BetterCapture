//
//  RecordingCountdown.swift
//  BetterCapture
//

import Foundation
import OSLog

/// Counts down before a recording started from the menu bar begins, see ``CountdownDuration``.
///
/// While running, it updates often enough for the menu bar's countdown ring to move smoothly.
@MainActor
@Observable
final class RecordingCountdown {

    private(set) var isRunning = false
    /// Whole seconds left, see ``CountdownClock/secondsLeft(at:)``
    private(set) var secondsLeft = 0
    /// Share of the countdown left, from 1 down to 0
    private(set) var fractionLeft = 0.0

    @ObservationIgnored private var task: Task<Void, Never>?

    private static let tickInterval: Duration = .milliseconds(100)

    private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "BetterCapture", category: "RecordingCountdown")

    /// Counts down for the chosen duration, if it isn't off
    /// - Returns: Whether to go on and start recording, `false` if the countdown was cancelled
    func run(_ duration: CountdownDuration) async -> Bool {
        guard duration != .off else { return true }

        logger.info("Counting down \(duration.seconds) seconds before recording")
        let didFinish = await run(duration: TimeInterval(duration.seconds))
        if !didFinish {
            logger.info("Countdown cancelled")
        }
        return didFinish
    }

    /// Counts down, returning once the countdown has ended
    /// - Returns: Whether the countdown ran to the end, rather than being cancelled
    func run(duration: TimeInterval) async -> Bool {
        guard !isRunning else { return false }

        let clock = CountdownClock(duration: duration)
        isRunning = true
        update(with: clock)

        let task = Task { [weak self] in
            while !clock.isFinished() {
                do {
                    try await Task.sleep(for: min(Self.tickInterval, .seconds(clock.remaining())))
                } catch {
                    return
                }
                self?.update(with: clock)
            }
        }
        self.task = task
        await task.value

        self.task = nil
        isRunning = false
        secondsLeft = 0
        fractionLeft = 0
        return !task.isCancelled
    }

    func cancel() {
        task?.cancel()
    }

    private func update(with clock: CountdownClock) {
        let now = Date.now
        secondsLeft = clock.secondsLeft(at: now)
        fractionLeft = clock.fractionLeft(at: now)
    }
}
