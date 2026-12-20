//
//  CompactBadgeVisibilityTests.swift
//  BetterCaptureTests
//

import Testing
@testable import BetterCapture

struct CompactBadgeVisibilityTests {

    @Test func startsHidden() {
        #expect(!CompactBadgeVisibility().isVisible(layoutMode: .compact))
    }

    @Test func toggleShowsAndHides() {
        var visibility = CompactBadgeVisibility()

        visibility.toggle()
        #expect(visibility.isVisible(layoutMode: .compact))

        visibility.toggle()
        #expect(!visibility.isVisible(layoutMode: .compact))
    }

    @Test func neverVisibleInComfortableLayout() {
        var visibility = CompactBadgeVisibility()
        visibility.toggle()
        #expect(!visibility.isVisible(layoutMode: .comfortable))
    }

    @Test func hideAfterAction() {
        var visibility = CompactBadgeVisibility()
        visibility.toggle()

        visibility.hide()

        #expect(!visibility.isVisible(layoutMode: .compact))
    }

    @Test func recordingStartHides() {
        var visibility = CompactBadgeVisibility()
        visibility.toggle()

        visibility.update(isRecording: true, isCountingDown: false)

        #expect(!visibility.isVisible(layoutMode: .compact))
    }

    @Test func recordingStopHides() {
        var visibility = CompactBadgeVisibility()
        visibility.update(isRecording: true, isCountingDown: false)
        visibility.toggle()

        visibility.update(isRecording: false, isCountingDown: false)

        #expect(!visibility.isVisible(layoutMode: .compact))
    }

    @Test func unchangedStateKeepsBadge() {
        var visibility = CompactBadgeVisibility()
        visibility.update(isRecording: true, isCountingDown: false)
        visibility.toggle()

        visibility.update(isRecording: true, isCountingDown: false)

        #expect(visibility.isVisible(layoutMode: .compact))
    }

    @Test func countdownStartHides() {
        var visibility = CompactBadgeVisibility()
        visibility.toggle()

        visibility.update(isRecording: false, isCountingDown: true)

        #expect(!visibility.isVisible(layoutMode: .compact))
    }

    /// The badge reopened during the countdown hides once the recording takes over
    @Test func countdownHandingOverToRecordingHides() {
        var visibility = CompactBadgeVisibility()
        visibility.update(isRecording: false, isCountingDown: true)
        visibility.toggle()

        visibility.update(isRecording: true, isCountingDown: false)

        #expect(!visibility.isVisible(layoutMode: .compact))
    }

    @Test func cancelledCountdownHides() {
        var visibility = CompactBadgeVisibility()
        visibility.update(isRecording: false, isCountingDown: true)
        visibility.toggle()

        visibility.update(isRecording: false, isCountingDown: false)

        #expect(!visibility.isVisible(layoutMode: .compact))
    }
}
