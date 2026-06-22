import DomainInterface

/// Concrete ``HomeContentRepository`` backed by static in-memory data.
///
/// Stands in for real persistence/networking in the foundation slice. It
/// depends only on the Domain abstraction it implements — never on the Feature
/// layer.
public struct InMemoryHomeContentRepository: HomeContentRepository {
    private let items: [HomeItem]

    public init(items: [HomeItem] = InMemoryHomeContentRepository.defaultItems) {
        self.items = items
    }

    public func loadItems() async throws -> [HomeItem] {
        items
    }

    public static let defaultItems: [HomeItem] = [
        HomeItem(title: "Welcome to lyrra"),
        HomeItem(title: "Feature depends on Domain"),
        HomeItem(title: "Data depends on Domain"),
        HomeItem(title: "Wired at the App composition root")
    ]
}
