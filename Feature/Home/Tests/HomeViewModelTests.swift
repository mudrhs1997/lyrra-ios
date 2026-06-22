import DomainInterface
import DomainTesting
import XCTest
@testable import Home

@MainActor
final class HomeViewModelTests: XCTestCase {
    /// Proof that the vertical slice is wired: the view model must drive the
    /// Domain use case and surface its result.
    func test_onAppear_invokesUseCaseAndPublishesItems() async {
        let expected = [HomeItem(title: "Wired")]
        let useCase = LoadHomeContentUseCaseSpy(stubbedResult: .success(expected))
        let sut = HomeViewModel(loadHomeContent: useCase)

        await sut.onAppear()

        XCTAssertEqual(useCase.executeCallCount, 1)
        XCTAssertEqual(sut.items, expected)
        XCTAssertFalse(sut.isLoading)
    }

    func test_onAppear_whenUseCaseFails_publishesNoItems() async {
        let useCase = LoadHomeContentUseCaseSpy(stubbedResult: .failure(SampleError.any))
        let sut = HomeViewModel(loadHomeContent: useCase)

        await sut.onAppear()

        XCTAssertEqual(useCase.executeCallCount, 1)
        XCTAssertTrue(sut.items.isEmpty)
    }
}

private enum SampleError: Error {
    case any
}
