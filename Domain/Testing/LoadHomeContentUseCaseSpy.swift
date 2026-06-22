import DomainInterface

/// Interface-conforming spy use case that records invocations.
///
/// Used by Feature tests to prove the presentation layer actually drives the
/// Domain use case, without pulling in a concrete implementation.
public final class LoadHomeContentUseCaseSpy: LoadHomeContentUseCase {
    public private(set) var executeCallCount = 0
    public var stubbedResult: Result<[HomeItem], Error>

    public init(stubbedResult: Result<[HomeItem], Error> = .success([])) {
        self.stubbedResult = stubbedResult
    }

    public func execute() async throws -> [HomeItem] {
        executeCallCount += 1
        return try stubbedResult.get()
    }
}
