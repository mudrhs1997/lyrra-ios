import DomainInterface

/// Interface-conforming fake repository for use in tests of any consumer.
public final class HomeContentRepositorySpy: HomeContentRepository {
    public private(set) var loadItemsCallCount = 0
    public var stubbedItems: [HomeItem]

    public init(stubbedItems: [HomeItem] = []) {
        self.stubbedItems = stubbedItems
    }

    public func loadItems() async throws -> [HomeItem] {
        loadItemsCallCount += 1
        return stubbedItems
    }
}
