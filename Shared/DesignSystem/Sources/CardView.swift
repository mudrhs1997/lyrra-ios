import DesignSystemInterface
import SwiftUI

/// Reusable container that applies the standard padding and corner styling
/// derived from ``DesignTokens``.
public struct CardView<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
            .padding(DesignTokens.contentSpacing)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: DesignTokens.cornerRadius))
    }
}
