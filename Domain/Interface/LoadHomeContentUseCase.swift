/// Business operation that produces the content shown on the Home screen.
///
/// Features depend on this abstraction (not on a concrete use case), keeping
/// presentation decoupled from how the content is produced.
public protocol LoadHomeContentUseCase {
    func execute() async throws -> [HomeItem]
}
