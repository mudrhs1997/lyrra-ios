import DomainInterface
import Foundation

/// Presentation state for the Home screen.
///
/// Drives the ``LoadHomeContentUseCase`` (a Domain abstraction) and publishes
/// the resulting items; it never touches the Data layer directly.
@MainActor
public final class HomeViewModel: ObservableObject {
    @Published public private(set) var items: [HomeItem] = []
    @Published public private(set) var isLoading = false

    private let loadHomeContent: LoadHomeContentUseCase

    public init(loadHomeContent: LoadHomeContentUseCase) {
        self.loadHomeContent = loadHomeContent
    }

    public func onAppear() async {
        isLoading = true
        defer { isLoading = false }
        items = await (try? loadHomeContent.execute()) ?? []
    }
}
