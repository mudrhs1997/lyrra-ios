import DomainInterface
import HomeInterface
import SwiftUI

/// Owns Home's navigation. Views and view models emit intent; the coordinator
/// decides what is shown next. For the foundation slice there is a single
/// screen, hosted in a `NavigationStack` so future routes can be added here.
@MainActor
public final class HomeCoordinator {
    private let loadHomeContent: LoadHomeContentUseCase

    public init(loadHomeContent: LoadHomeContentUseCase) {
        self.loadHomeContent = loadHomeContent
    }

    public func start() -> AnyView {
        let viewModel = HomeViewModel(loadHomeContent: loadHomeContent)
        return AnyView(
            NavigationStack {
                HomeView(viewModel: viewModel)
            }
        )
    }
}
