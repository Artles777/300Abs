import SwiftUI

struct StatCardView: View {
    enum LayoutStyle {
        case regular
        case compact
    }

    let title: String
    let value: String
    let systemImage: String
    var style: LayoutStyle = .regular

    var body: some View {
        VStack(alignment: .leading, spacing: contentSpacing) {
            Image(systemName: systemImage)
                .font(.system(size: iconSize, weight: .semibold))
                .foregroundStyle(AppColors.accent)

            VStack(alignment: .leading, spacing: 6) {
                Text(value)
                    .font(.system(size: valueFontSize, weight: .bold, design: .rounded))
                    .foregroundStyle(AppColors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)

                Text(title)
                    .font(.system(size: titleFontSize, weight: .semibold, design: .rounded))
                    .foregroundStyle(AppColors.textSecondary)
                    .lineLimit(style == .compact ? 1 : 2)
                    .minimumScaleFactor(0.85)
            }
        }
        .frame(
            minWidth: style == .compact ? 104 : nil,
            maxWidth: .infinity,
            minHeight: minHeight,
            alignment: .topLeading
        )
        .padding(cardPadding)
        .dashboardCard(
            background: AppColors.surface,
            cornerRadius: style == .compact ? 22 : 28
        )
    }

    private var contentSpacing: CGFloat {
        style == .compact ? AppSpacing.small : AppSpacing.medium
    }

    private var iconSize: CGFloat {
        style == .compact ? 16 : 18
    }

    private var valueFontSize: CGFloat {
        style == .compact ? 22 : 28
    }

    private var titleFontSize: CGFloat {
        style == .compact ? 12 : 13
    }

    private var minHeight: CGFloat {
        style == .compact ? 104 : 132
    }

    private var cardPadding: CGFloat {
        style == .compact ? 14 : AppSpacing.large
    }
}
