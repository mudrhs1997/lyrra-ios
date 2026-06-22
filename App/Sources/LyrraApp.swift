import HomeInterface
import SwiftUI

@main
struct LyrraApp: App {
    private let homeFactory: HomeFactory = CompositionRoot.makeHomeFactory()

    var body: some Scene {
        WindowGroup {
            homeFactory.makeHomeView()
        }
    }
}
