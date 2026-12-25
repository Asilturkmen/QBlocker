import AppKit
import ServiceManagement

/// The menu bar icon and its settings. The app has no window and no Dock icon.
@main
@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private enum Key {
        static let blocking = "blocking"
        static let holdToQuit = "holdToQuit"
        static let didSetUpLoginItem = "didSetUpLoginItem"
        static let didOfferAccessibility = "didOfferAccessibility"
    }

    private let defaults = UserDefaults.standard
    private let hotKey = QuitHotKey()
    private let keyTap = QuitKeyTap()
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    private var holdTask: Task<Void, Error>?

    static func main() {
        let app = NSApplication.shared
        let delegate = AppDelegate()
        app.delegate = delegate
        withExtendedLifetime(delegate) { app.run() }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        defaults.register(defaults: [Key.blocking: true])

        let menu = NSMenu()
        menu.autoenablesItems = false
        menu.delegate = self
        statusItem.menu = menu

        hotKey.onPress = { [unowned self] in quitKeyPressed() }
        hotKey.onRelease = { [unowned self] in holdTask?.cancel() }
        applyBlocking()

        // Posted whenever an Accessibility permission changes, for any app.
        DistributedNotificationCenter.default().addObserver(
            self, selector: #selector(accessibilityChanged), name: .init("com.apple.accessibility.api"), object: nil)

        // Keep blocking after a restart. From the second launch on, this is the user's choice.
        if !defaults.bool(forKey: Key.didSetUpLoginItem) {
            defaults.set(true, forKey: Key.didSetUpLoginItem)
            setLoginItem(true)
        }
        if hotKey.isActive, !keyTap.isActive, !defaults.bool(forKey: Key.didOfferAccessibility) {
            defaults.set(true, forKey: Key.didOfferAccessibility)
            offerAccessibility()
        }
    }

    // MARK: - ⌘Q

    /// By default this does nothing: the press ends here. With "Hold for 1 Second to Quit" on, it asks
    /// the frontmost app to quit the same way the Dock does, so unsaved work still brings up a prompt.
    private func quitKeyPressed() {
        guard defaults.bool(forKey: Key.holdToQuit),
              let app = NSWorkspace.shared.frontmostApplication,
              app.bundleIdentifier != "com.apple.finder" // ⌘Q doesn't quit Finder normally either.
        else { return }
        holdTask?.cancel()
        holdTask = Task {
            try await Task.sleep(for: .seconds(1))
            // If ⌘ is released first, macOS reports the release only once Q is up too.
            if NSEvent.modifierFlags.contains(.command) { app.terminate() }
        }
    }

    private func applyBlocking() {
        if defaults.bool(forKey: Key.blocking) {
            let status = hotKey.activate()
            keyTap.activate()
            if status != noErr {
                show(String(localized: "Couldn’t block ⌘Q"),
                     String(localized: "Another app may be using the ⌘Q shortcut (error \(status))."))
            }
        } else {
            holdTask?.cancel()
            hotKey.deactivate()
            keyTap.deactivate()
        }
        // The icon shows what is really happening, not just the setting.
        statusItem.button?.image = StatusIcon.image(blocking: hotKey.isActive)
        statusItem.button?.appearsDisabled = !hotKey.isActive
    }

    // MARK: - Accessibility

    @objc private func offerAccessibility() {
        let alert = NSAlert()
        alert.messageText = String(localized: "Also block Q in the ⌘Tab switcher?")
        alert.informativeText = String(localized: "⌘Q is already blocked. But while the ⌘Tab switcher is open, pressing Q still quits the selected app. Blocking that too needs the Accessibility permission: turn on QBlocker in the list that opens.")
        alert.addButton(withTitle: String(localized: "Continue"))
        alert.addButton(withTitle: String(localized: "Not Now"))
        NSApp.activate()
        if alert.runModal() == .alertFirstButtonReturn { QuitKeyTap.requestPermission() }
    }

    @objc private func accessibilityChanged() {
        Task {
            try? await Task.sleep(for: .seconds(1)) // The new value isn't readable right away.
            applyBlocking()
        }
    }

    // MARK: - Menu

    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        menu.addItem(item(String(localized: "Block ⌘Q"), #selector(toggleBlocking), on: hotKey.isActive))
        if hotKey.isActive, !keyTap.isActive {
            menu.addItem(item(String(localized: "Also Block in ⌘Tab…"), #selector(offerAccessibility)))
        }
        let hold = item(String(localized: "Hold for 1 Second to Quit"), #selector(toggleHoldToQuit), on: defaults.bool(forKey: Key.holdToQuit))
        hold.isEnabled = hotKey.isActive
        menu.addItem(hold)
        menu.addItem(.separator())
        menu.addItem(item(String(localized: "Open at Login"), #selector(toggleLoginItem), on: SMAppService.mainApp.status == .enabled))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: String(localized: "Quit QBlocker"), action: #selector(NSApplication.terminate), keyEquivalent: ""))
    }

    private func item(_ title: String, _ action: Selector, on: Bool = false) -> NSMenuItem {
        let item = NSMenuItem(title: title, action: action, keyEquivalent: "")
        item.target = self
        item.state = on ? .on : .off
        return item
    }

    @objc private func toggleBlocking() {
        defaults.set(!hotKey.isActive, forKey: Key.blocking)
        applyBlocking()
    }

    @objc private func toggleHoldToQuit() {
        defaults.set(!defaults.bool(forKey: Key.holdToQuit), forKey: Key.holdToQuit)
    }

    @objc private func toggleLoginItem() {
        setLoginItem(SMAppService.mainApp.status != .enabled)
    }

    private func setLoginItem(_ enabled: Bool) {
        let service = SMAppService.mainApp
        do {
            if enabled { try service.register() } else { try service.unregister() }
        } catch {
            // If the user turned it off in System Settings, it can only be turned back on there.
            if service.status == .requiresApproval {
                SMAppService.openSystemSettingsLoginItems()
            } else {
                show(String(localized: "Couldn’t change the login setting"), error.localizedDescription)
            }
        }
    }

    private func show(_ title: String, _ detail: String) {
        let alert = NSAlert()
        alert.messageText = title
        alert.informativeText = detail
        NSApp.activate()
        alert.runModal()
    }
}
