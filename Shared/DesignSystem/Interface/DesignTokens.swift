import SwiftUI

/// Public design tokens consumed across features.
///
/// Lives in the DesignSystem Interface so any module can reference tokens
/// without depending on the concrete component implementations.
public enum DesignTokens {
    public static let contentSpacing: CGFloat = 16
    public static let cornerRadius: CGFloat = 12
    public static let titleFont: Font = .largeTitle.bold()
}
