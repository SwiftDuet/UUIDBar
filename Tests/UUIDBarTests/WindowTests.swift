import SwiftDuetTesting
import Testing
@testable import UUIDBar
import UUIDModel

// A TestPage takes the place of the window's page, so these tests need no screen.

@MainActor @Test func pageStartsWithTheCurrentUUID() throws {
    let generator = UUIDGenerator()
    let page = try TestPage(for: UUIDWindow(generator: generator))

    #expect(try page.state.uuid == generator.text)
}

@MainActor @Test func generatingFromThePageShowsTheNewUUID() throws {
    let generator = UUIDGenerator()
    let first = generator.text
    let status = UUIDStatusItem(generator: generator)
    let window = try #require(status.window as? UUIDWindow)
    let page = try TestPage(for: window)

    try page.invoke.generate()

    #expect(generator.text != first)
    #expect(try page.state.uuid == generator.text)
}

@MainActor @Test func openingThePopoverGeneratesAnotherUUID() throws {
    let generator = UUIDGenerator()
    let first = generator.text
    let status = UUIDStatusItem(generator: generator)
    let window = try #require(status.window as? UUIDWindow)
    let page = try TestPage(for: window)

    window.didGainFocus()

    #expect(generator.text != first)
    #expect(try page.state.uuid == generator.text)
}
