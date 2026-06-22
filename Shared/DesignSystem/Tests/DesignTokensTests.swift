import DesignSystemInterface
import XCTest
@testable import DesignSystem

final class DesignTokensTests: XCTestCase {
    func test_contentSpacing_isPositive() {
        XCTAssertGreaterThan(DesignTokens.contentSpacing, 0)
    }

    func test_cornerRadius_isPositive() {
        XCTAssertGreaterThan(DesignTokens.cornerRadius, 0)
    }
}
