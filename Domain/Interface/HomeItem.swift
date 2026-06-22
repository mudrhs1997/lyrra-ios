import Foundation

/// A product-agnostic placeholder entity surfaced on the Home screen.
///
/// The Home vertical slice exists to prove the `Feature -> Domain <- Data`
/// wiring; this entity will be replaced once lyrra's first real feature is
/// planned.
public struct HomeItem: Equatable, Identifiable {
    public let id: UUID
    public let title: String

    public init(id: UUID = UUID(), title: String) {
        self.id = id
        self.title = title
    }
}
