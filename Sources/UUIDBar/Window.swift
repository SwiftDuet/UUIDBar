import Foundation
import SwiftDuet
import UUIDModel

/// Controller of the popover, which shows the current UUID, a button that generates a new one, and one that copies it.
///
/// Each time the popover opens, it generates a new UUID.
@Exposed("Frontend/UUIDWindow.js")
final class UUIDWindow: Window {
    @Tell var uuid: String

    private let generator: UUIDGenerator

    /// The popover's page.
    override var page: any Page {
        LocalPage(index: Bundle.module.url(forResource: "uuid", withExtension: "html", subdirectory: "Frontend")!)
    }

    init(generator: UUIDGenerator) {
        self.generator = generator
        uuid = generator.text
        super.init(
            title: "UUID",
            size: Size(width: 417, height: 198)
        )
    }

    /// Generates a new UUID, which the generator's delegate shows.
    @Invocable func generate() {
        generator.generate()
    }

    /// Copies the current UUID to the clipboard.
    @Invocable func copy() {
        Clipboard.shared.setText(generator.text)
    }

    /// The popover opened: it takes the keyboard when it does, and closes when it loses it.
    override func didGainFocus() {
        generator.generate()
    }
}
