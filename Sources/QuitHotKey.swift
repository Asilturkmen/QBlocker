import Carbon.HIToolbox

/// Registers ⌘Q as a system-wide hotkey, so the press never reaches the frontmost app.
/// It doesn't listen to the keyboard: it needs no permission and also works in password fields.
/// Only plain ⌘Q matches; ⇧⌘Q (log out), ⌃⌘Q (lock screen) and ⌥⌘Q keep working.
@MainActor
final class QuitHotKey {
    var onPress: () -> Void = {}
    var onRelease: () -> Void = {}

    private var hotKey: EventHotKeyRef?

    var isActive: Bool { hotKey != nil }

    init() {
        let events = [kEventHotKeyPressed, kEventHotKeyReleased].map {
            EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32($0))
        }
        InstallEventHandler(GetEventDispatcherTarget(), { _, event, context in
            let isPress = GetEventKind(event) == UInt32(kEventHotKeyPressed)
            let quitHotKey = Unmanaged<QuitHotKey>.fromOpaque(context!).takeUnretainedValue()
            // Carbon delivers events on the main thread.
            MainActor.assumeIsolated {
                isPress ? quitHotKey.onPress() : quitHotKey.onRelease()
            }
            return noErr
        }, events.count, events, Unmanaged.passUnretained(self).toOpaque(), nil)
    }

    /// Returns an error code if the hotkey can't be registered, e.g. another app owns ⌘Q exclusively.
    func activate() -> OSStatus {
        guard hotKey == nil else { return noErr }
        let id = EventHotKeyID(signature: 0x5142_4C4B /* "QBLK" */, id: 1)
        return RegisterEventHotKey(UInt32(kVK_ANSI_Q), UInt32(cmdKey), id, GetEventDispatcherTarget(), 0, &hotKey)
    }

    func deactivate() {
        guard let hotKey else { return }
        UnregisterEventHotKey(hotKey)
        self.hotKey = nil
    }
}
