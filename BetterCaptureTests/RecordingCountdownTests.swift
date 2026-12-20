//
//  RecordingCountdownTests.swift
//  BetterCaptureTests
//

import Testing
@testable import BetterCapture

/// Runs short real countdowns, so these take a fraction of a second each
@MainActor
struct RecordingCountdownTests {

    @Test func isNotRunningByDefault() {
        let countdown = RecordingCountdown()
        #expect(countdown.isRunning == false)
        #expect(countdown.secondsLeft == 0)
    }

    @Test func offStartsRightAway() async {
        let countdown = RecordingCountdown()
        #expect(await countdown.run(.off))
        #expect(countdown.isRunning == false)
    }

    @Test func runsToTheEnd() async {
        let countdown = RecordingCountdown()
        let didFinish = await countdown.run(duration: 0.2)

        #expect(didFinish)
        #expect(countdown.isRunning == false)
        #expect(countdown.secondsLeft == 0)
        #expect(countdown.fractionLeft == 0)
    }

    @Test func showsTimeLeftWhileRunning() async {
        let countdown = RecordingCountdown()
        let run = Task { await countdown.run(duration: 10) }
        await waitUntilRunning(countdown)

        #expect(countdown.secondsLeft == 10)
        #expect(countdown.fractionLeft > 0.9)

        countdown.cancel()
        _ = await run.value
    }

    @Test func cancelStopsTheCountdown() async {
        let countdown = RecordingCountdown()
        let run = Task { await countdown.run(duration: 10) }
        await waitUntilRunning(countdown)

        countdown.cancel()

        #expect(await run.value == false)
        #expect(countdown.isRunning == false)
        #expect(countdown.secondsLeft == 0)
    }

    @Test func secondRunWhileRunningIsRejected() async {
        let countdown = RecordingCountdown()
        let run = Task { await countdown.run(duration: 10) }
        await waitUntilRunning(countdown)

        #expect(await countdown.run(duration: 1) == false)
        #expect(countdown.isRunning)

        countdown.cancel()
        _ = await run.value
    }

    private func waitUntilRunning(_ countdown: RecordingCountdown) async {
        while !countdown.isRunning {
            await Task.yield()
        }
    }
}
