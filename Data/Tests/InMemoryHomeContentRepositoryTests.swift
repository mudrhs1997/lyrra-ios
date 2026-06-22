import DomainInterface
import XCTest
@testable import Data

final class InMemoryHomeContentRepositoryTests: XCTestCase {
    func test_loadItems_returnsProvidedItems() async throws {
        let expected = [HomeItem(title: "Only")]
        let sut = InMemoryHomeContentRepository(items: expected)

        let result = try await sut.loadItems()

        XCTAssertEqual(result, expected)
    }

    func test_loadItems_defaultsAreNotEmpty() async throws {
        let sut = InMemoryHomeContentRepository()

        let result = try await sut.loadItems()

        XCTAssertFalse(result.isEmpty)
    }
}
