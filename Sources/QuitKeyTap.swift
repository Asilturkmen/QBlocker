import ApplicationServices
import Carbon.HIToolbox

/// Swallows the ⌘Q presses that get past `QuitHotKey`: hotkeys don't fire while the ⌘Tab switcher is
/// open or while fn is held. Needs the Accessibility permission; without it, this layer stays off.
///
/// The tap sits after the hotkey stage (`cgAnnotatedSessionEventTap`), so it never sees a press the
/// hotkey already handled. It only checks whether a key is ⌘Q and stores nothing.
///
/// Limit: macOS hides key presses from taps while a password field is focused, so in that state
/// Q in the ⌘Tab switcher still quits the selected app.
@MainActor
final class QuitKeyTap {
    private var port: CFMachPort?
    private var activity: NSObjectProtocol?

    var isActive: Bool { port != nil }

    /// Shows the macOS prompt that leads to Privacy & Security → Accessibility.
    static func requestPermission() {
        AXIsProcessTrustedWithOptions(["AXTrustedCheckOptionPrompt": true] as CFDictionary)
    }

    /// Starts the tap if the permission is granted, and stops it if the permission was taken away.
    func activate() {
        guard AXIsProcessTrusted() else { return deactivate() }
        guard port == nil else { return }
        port = CGEvent.tapCreate(
            tap: .cgAnnotatedSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
            eventsOfInterest: 1 << CGEventType.keyDown.rawValue,
            callback: { _, type, event, context in
                guard type == .keyDown else {
                    // macOS switches off a tap that answers too slowly.
                    let tap = Unmanaged<QuitKeyTap>.fromOpaque(context!).takeUnretainedValue()
                    MainActor.assumeIsolated { tap.resume() }
                    return Unmanaged.passUnretained(event)
                }
                let modifiers = event.flags.intersection([.maskCommand, .maskShift, .maskAlternate, .maskControl])
                let isQuit = modifiers == .maskCommand
                    && event.getIntegerValueField(.keyboardEventKeycode) == Int64(kVK_ANSI_Q)
                return isQuit ? nil : Unmanaged.passUnretained(event)
            },
            userInfo: Unmanaged.passUnretained(self).toOpaque())
        guard let port else { return }
        CFRunLoopAddSource(CFRunLoopGetMain(), CFMachPortCreateRunLoopSource(nil, port, 0), .commonModes)
        // Every key press waits for this process, so keep App Nap from slowing it down.
        activity = ProcessInfo.processInfo.beginActivity(options: .userInitiatedAllowingIdleSystemSleep, reason: "⌘Q tap")
    }

    func deactivate() {
        guard let port else { return }
        CFMachPortInvalidate(port)
        self.port = nil
        activity.map(ProcessInfo.processInfo.endActivity)
        activity = nil
    }

    private func resume() {
        guard let port, AXIsProcessTrusted() else { return deactivate() }
        CGEvent.tapEnable(tap: port, enable: true)
    }
}
