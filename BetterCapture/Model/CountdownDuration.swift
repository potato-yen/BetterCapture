//
//  CountdownDuration.swift
//  BetterCapture
//

import Foundation

/// How long to count down before a recording started from the menu bar begins
enum CountdownDuration: Int, CaseIterable, Identifiable {
    /// The `UserDefaults` key used to persist the countdown duration
    static let storageKey = "countdownDuration"

    case off = 0
    case threeSeconds = 3
    case fiveSeconds = 5
    case tenSeconds = 10

    var id: Int { rawValue }

    var seconds: Int { rawValue }

    var label: String {
        switch self {
        case .off: "Off"
        default: "\(rawValue) seconds"
        }
    }
}
