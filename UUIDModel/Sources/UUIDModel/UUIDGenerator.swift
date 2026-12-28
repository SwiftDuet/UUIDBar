import Foundation

/// Tells its delegate when the UUID changes.
@MainActor
public protocol UUIDGeneratorDelegate: AnyObject {
    /// The generator has a new UUID.
    func generatorDidChange(_ generator: UUIDGenerator)
}

/// The model: the current UUID, which a new one replaces.
///
/// It's in a dynamic library of its own, `UUIDModel`, so that the sample shows how `sd-cli bundle` puts the libraries
/// an executable links into the application bundle.
@MainActor
public final class UUIDGenerator {
    /// The current UUID.
    public private(set) var uuid = UUID()

    /// Told of each new UUID.
    public weak var delegate: (any UUIDGeneratorDelegate)?

    /// The current UUID as text, in uppercase, as `UUID` writes it.
    public var text: String {
        uuid.uuidString
    }

    /// Creates a generator with a new UUID.
    public init() {}

    /// Replaces the UUID with a new one.
    public func generate() {
        uuid = UUID()
        delegate?.generatorDidChange(self)
    }
}
