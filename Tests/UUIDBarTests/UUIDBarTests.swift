@testable import UUIDBar
import UUIDModel
import Foundation
import Testing

/// Records the UUIDs that the generator reports.
@MainActor
final class GeneratorDelegate: UUIDGeneratorDelegate {
    var reported: [String] = []

    func generatorDidChange(_ generator: UUIDGenerator) {
        reported.append(generator.text)
    }
}

@MainActor @Test func generatingReplacesTheUUIDAndTellsTheDelegate() {
    let generator = UUIDGenerator()
    let delegate = GeneratorDelegate()
    generator.delegate = delegate
    let first = generator.text

    generator.generate()

    #expect(generator.text != first)
    #expect(delegate.reported == [generator.text])
    #expect(UUID(uuidString: generator.text) != nil)
}
