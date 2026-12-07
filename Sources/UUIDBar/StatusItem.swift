import Foundation
import SDBundlerMailbox
import SwiftDuet
import UUIDModel

/// The icon in the menu bar on macOS, in the notification area of the taskbar on Windows, or in the panel on Linux.
///
/// A click shows the popover with the current UUID, or on Windows the window beside the icon, or on Linux a window
/// without a frame where the desktop puts it; a secondary click, or one with Control on macOS, opens the menu, which
/// generates a new UUID and copies it to the clipboard.
final class UUIDStatusItem: StatusItem, UUIDGeneratorDelegate {
    private let generator: UUIDGenerator
    private let panel: UUIDWindow

    init(generator: UUIDGenerator) {
        self.generator = generator
        panel = UUIDWindow(generator: generator)
        super.init()
        generator.delegate = self
    }

    /// The icon: a number sign in a square, which SF Symbols has on macOS, and a PNG image elsewhere, white for a dark
    /// taskbar and nearly black for a light one. The images are read once.
    private static let statusIcon = StatusItemIcon.png(
        Bundle.module.url(forResource: "Status", withExtension: "png", subdirectory: "Icons")!,
        light: Bundle.module.url(forResource: "Status-Light", withExtension: "png", subdirectory: "Icons")!
    ).appleSFSymbol("number.square")

    override var icon: StatusItemIcon {
        Self.statusIcon
    }

    override var toolTip: String? {
        "\(AppIdentity.name) \(AppIdentity.version): \(generator.text)"
    }

    override var window: Window? {
        panel
    }

    override var menu: Menu? {
        Menu {
            MenuItem("&New UUID", shortcut: "n") { self.generator.generate() }
            MenuItem("New UUID and &Copy", shortcut: KeyboardShortcut("c", modifiers: [.command, .shift])) {
                self.generator.generate()
                self.copy()
            }
            MenuItem("&Copy UUID", shortcut: "c") { self.copy() }
            MenuItem.separator
            MenuItem.quit
        }
    }

    func generatorDidChange(_ generator: UUIDGenerator) {
        panel.uuid = generator.text
        update()
    }

    /// Copies the current UUID to the clipboard.
    func copy() {
        Clipboard.shared.setText(generator.text)
    }
}
