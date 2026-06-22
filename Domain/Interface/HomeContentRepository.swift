/// Abstraction the Domain declares and the Data layer implements.
///
/// Defined in the Domain so business logic depends only on this contract,
/// never on a concrete persistence or networking implementation.
public protocol HomeContentRepository {
    func loadItems() async throws -> [HomeItem]
}
