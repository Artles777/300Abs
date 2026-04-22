import SwiftUI

private struct DashboardCardModifier: ViewModifier {
    let background: Color
    let cornerRadius: CGFloat

    func body(content: Content) -> some View {
        content
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(AppColors.border, lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.22), radius: 16, x: 0, y: 10)
    }
}

extension View {
    func dashboardCard(
        background: Color = AppColors.surface,
        cornerRadius: CGFloat = 28
    ) -> some View {
        modifier(DashboardCardModifier(background: background, cornerRadius: cornerRadius))
    }
}
