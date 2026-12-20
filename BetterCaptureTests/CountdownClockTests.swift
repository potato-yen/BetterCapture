//
//  CountdownClockTests.swift
//  BetterCaptureTests
//

import Foundation
import Testing
@testable import BetterCapture

struct CountdownClockTests {

    private let start = Date(timeIntervalSinceReferenceDate: 0)

    @Test func remainingCountsDownFromDuration() {
        let clock = CountdownClock(duration: 3, startedAt: start)
        #expect(clock.remaining(at: start) == 3)
        #expect(clock.remaining(at: start + 1.25) == 1.75)
    }

    @Test func remainingStopsAtZero() {
        let clock = CountdownClock(duration: 3, startedAt: start)
        #expect(clock.remaining(at: start + 5) == 0)
    }

    @Test func isFinishedOnlyOnceTimeIsUp() {
        let clock = CountdownClock(duration: 3, startedAt: start)
        #expect(clock.isFinished(at: start + 2.9) == false)
        #expect(clock.isFinished(at: start + 3))
    }

    @Test(arguments: [(0.0, 3), (0.1, 3), (0.99, 3), (1.0, 2), (2.5, 1), (2.99, 1), (3.0, 0), (4.0, 0)])
    func secondsLeftRoundsUp(elapsed: Double, expected: Int) {
        let clock = CountdownClock(duration: 3, startedAt: start)
        #expect(clock.secondsLeft(at: start + elapsed) == expected)
    }

    @Test func fractionLeftGoesFromOneToZero() {
        let clock = CountdownClock(duration: 4, startedAt: start)
        #expect(clock.fractionLeft(at: start) == 1)
        #expect(clock.fractionLeft(at: start + 1) == 0.75)
        #expect(clock.fractionLeft(at: start + 4) == 0)
    }

    @Test func zeroDurationIsFinishedImmediately() {
        let clock = CountdownClock(duration: 0, startedAt: start)
        #expect(clock.isFinished(at: start))
        #expect(clock.fractionLeft(at: start) == 0)
    }
}
