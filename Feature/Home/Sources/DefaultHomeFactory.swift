import DomainInterface
import HomeInterface
import SwiftUI

/// Constructs the Home feature, hiding its concrete types behind
/// ``HomeFactory``. Wired with a Domain use case at the composition root.
public struct DefaultHomeFactory: HomeFactory {
    private let loadHomeContent: LoadHomeContentUseCase

    public init(loadHomeContent: LoadHomeContentUseCase) {
        self.loadHomeContent = loadHomeContent
    }

    @MainActor
    public func makeHomeView() -> AnyView {
        HomeCoordinator(loadHomeContent: loadHomeContent).start()
    }
}
