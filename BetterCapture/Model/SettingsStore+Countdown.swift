//
//  SettingsStore+Countdown.swift
//  BetterCapture
//

import Foundation

extension SettingsStore {

    /// How long to count down before a recording started from the menu bar begins.
    /// Recordings started from the command line never count down.
    var countdownDuration: CountdownDuration {
        get {
            access(keyPath: \.countdownDuration)
            return (defaults.object(forKey: CountdownDuration.storageKey) as? Int).flatMap(CountdownDuration.init) ?? .off
        }
        set {
            withMutation(keyPath: \.countdownDuration) {
                defaults.set(newValue.rawValue, forKey: CountdownDuration.storageKey)
            }
        }
    }
}
