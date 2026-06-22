import DomainInterface
import SwiftUI

/// Routes the Home feature can emit. Part of the public contract so other
/// features could navigate into Home without depending on its implementation.
public enum HomeRoute: Equatable {
    case itemDetail(itemID: UUID)
}

/// Builds the Home feature's entry view from the Domain abstractions it needs.
///
/// The concrete factory is constructed at the App composition root; consumers
/// depend only on this protocol.
public protocol HomeFactory {
    @MainActor
    func makeHomeView() -> AnyView
}
