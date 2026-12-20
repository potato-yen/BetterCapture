//
//  SettingsStoreCountdownTests.swift
//  BetterCaptureTests
//

import Foundation
import Testing
@testable import BetterCapture

/// Tests for the countdown before a recording starts, as SettingsStore stores it
@MainActor
struct SettingsStoreCountdownTests {

    /// Creates a fresh, empty UserDefaults suite.
    private func makeDefaults() -> UserDefaults {
        let suiteName = "com.sattlerjoshua.BetterCaptureTests.\(UUID().uuidString)"
        return UserDefaults(suiteName: suiteName)!
    }

    @Test func countdownDefaultsToOff() {
        let store = SettingsStore(defaults: makeDefaults())
        #expect(store.countdownDuration == .off)
    }

    @Test func countdownDurationPersists() {
        let defaults = makeDefaults()
        SettingsStore(defaults: defaults).countdownDuration = .fiveSeconds
        #expect(SettingsStore(defaults: defaults).countdownDuration == .fiveSeconds)
    }

    @Test func unknownCountdownDurationFallsBackToOff() {
        let defaults = makeDefaults()
        defaults.set(7, forKey: CountdownDuration.storageKey)
        #expect(SettingsStore(defaults: defaults).countdownDuration == .off)
    }
}
