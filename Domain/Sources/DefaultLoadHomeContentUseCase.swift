import DomainInterface

/// Default implementation of ``LoadHomeContentUseCase``.
///
/// Delegates to a ``HomeContentRepository`` supplied at the composition root,
/// demonstrating the inward dependency on Domain abstractions only.
public struct DefaultLoadHomeContentUseCase: LoadHomeContentUseCase {
    private let repository: HomeContentRepository

    public init(repository: HomeContentRepository) {
        self.repository = repository
    }

    public func execute() async throws -> [HomeItem] {
        try await repository.loadItems()
    }
}
