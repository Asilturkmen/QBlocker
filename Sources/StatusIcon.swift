import AppKit

/// Menu bar version of the app icon. While blocking, the tail of the Q runs through the ring like a
/// "prohibited" sign; otherwise it is a plain Q.
enum StatusIcon {
    static func image(blocking: Bool) -> NSImage {
        let image = NSImage(size: NSSize(width: 18, height: 18), flipped: false) { _ in
            let center = NSPoint(x: 8.4, y: 9.6)
            let radius = 6.3
            /// A point on the diagonal, measured from the center towards the lower right.
            func diagonal(_ distance: CGFloat) -> NSPoint {
                NSPoint(x: center.x + distance * 0.7071, y: center.y - distance * 0.7071)
            }
            let ring = NSBezierPath()
            ring.appendArc(withCenter: center, radius: radius, startAngle: 0, endAngle: 360)
            let tail = NSBezierPath()
            tail.move(to: diagonal(blocking ? -radius : radius * 0.35))
            tail.line(to: diagonal(radius + 3.4))
            for path in [ring, tail] {
                path.lineWidth = 2
                path.lineCapStyle = .round
                path.stroke()
            }
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = "QBlocker"
        return image
    }
}
