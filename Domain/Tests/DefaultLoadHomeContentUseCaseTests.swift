import DomainInterface
import DomainTesting
import XCTest
@testable import Domain

final class DefaultLoadHomeContentUseCaseTests: XCTestCase {
    func test_execute_returnsItemsFromRepository() async throws {
        let expected = [HomeItem(title: "First"), HomeItem(title: "Second")]
        let repository = HomeContentRepositorySpy(stubbedItems: expected)
        let sut = DefaultLoadHomeContentUseCase(repository: repository)

        let result = try await sut.execute()

        XCTAssertEqual(result, expected)
        XCTAssertEqual(repository.loadItemsCallCount, 1)
    }
}
