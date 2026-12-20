//
//  MenuBarCountdownImage.swift
//  BetterCapture
//

import AppKit

/// Renders the countdown before a recording for the menu bar status item:
/// a ring that empties clockwise like a clock hand, with the seconds left inside.
///
/// Shared by the SwiftUI menu bar label (comfortable layout) and the AppKit
/// status item (compact layout), like ``MenuBarTimerImage``.
enum MenuBarCountdownImage {

    private static let size = NSSize(width: 18, height: 18)
    private static let lineWidth: CGFloat = 1.5

    /// - Parameters:
    ///   - secondsLeft: The number shown inside the ring
    ///   - fractionLeft: How much of the ring is left, from 1 (full) down to 0 (empty)
    static func make(secondsLeft: Int, fractionLeft: Double) -> NSImage {
        let text = "\(secondsLeft)"
        // Two digits need a smaller font to fit inside the ring
        let font = NSFont.monospacedDigitSystemFont(ofSize: text.count > 1 ? 8 : 10, weight: .semibold)
        let attrs: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: NSColor.black
        ]

        let image = NSImage(size: size, flipped: false) { rect in
            let center = NSPoint(x: rect.midX, y: rect.midY)
            let radius = (min(rect.width, rect.height) - lineWidth) / 2 - 0.5

            // Track
            let track = NSBezierPath()
            track.appendArc(withCenter: center, radius: radius, startAngle: 0, endAngle: 360)
            track.lineWidth = lineWidth
            NSColor.black.withAlphaComponent(0.3).setStroke()
            track.stroke()

            // The part left, from the clock hand clockwise round to 12 o'clock
            let fraction = min(max(fractionLeft, 0), 1)
            if fraction > 0 {
                let progress = NSBezierPath()
                progress.appendArc(
                    withCenter: center,
                    radius: radius,
                    startAngle: -270 + 360 * fraction,
                    endAngle: -270,
                    clockwise: true
                )
                progress.lineWidth = lineWidth
                progress.lineCapStyle = .round
                NSColor.black.setStroke()
                progress.stroke()
            }

            // Center the digits on their cap height rather than the line height,
            // which includes the descender and would push them up
            let textWidth = (text as NSString).size(withAttributes: attrs).width
            let origin = NSPoint(
                x: center.x - textWidth / 2,
                y: center.y - font.capHeight / 2 + font.descender
            )
            (text as NSString).draw(at: origin, withAttributes: attrs)
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = "Recording starts in \(secondsLeft) seconds"
        return image
    }
}
