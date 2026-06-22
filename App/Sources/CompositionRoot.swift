import Data
import Domain
import DomainInterface
import Home
import HomeInterface

/// The application composition root.
///
/// This is the single place that knows about concrete types from every layer.
/// It assembles the `Feature -> Domain <- Data` graph: a Data repository is
/// injected into a Domain use case, which is injected into the Home feature
/// factory. No other module references concretes across boundaries.
enum CompositionRoot {
    static func makeHomeFactory() -> HomeFactory {
        let repository = InMemoryHomeContentRepository()
        let useCase = DefaultLoadHomeContentUseCase(repository: repository)
        return DefaultHomeFactory(loadHomeContent: useCase)
    }
}
