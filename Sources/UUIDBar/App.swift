import SwiftDuet
import UUIDModel

/// The application: an icon in the menu bar and nothing else, without an icon in the Dock.
@MainActor
final class AppDelegate: DesktopDelegate {
    let status = UUIDStatusItem(generator: UUIDGenerator())

    func didFinishLaunching() {
        Desktop.shared.attach(status)
    }
}

@main
struct UUIDBar {
    @MainActor
    static func main() {
        // It lives in the menu bar: it has no icon in the Dock, and no window keeps it running.
        Desktop.shared.showsDockIcon = false
        Desktop.shared.terminatesAfterLastWindowClosed = false
        Desktop.shared.delegate = AppDelegate()
        Desktop.shared.run()
    }
}
