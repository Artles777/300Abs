import SwiftUI

struct DashboardHeaderView: View {
    let summary: WorkoutSummary
    let infoAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            HStack(alignment: .top, spacing: AppSpacing.medium) {
                VStack(alignment: .leading, spacing: AppSpacing.xSmall) {
                    Text(summary.programTitle)
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(AppColors.textPrimary)
                        .accessibilityIdentifier("home.header.title")

                    Text(summary.planTitle)
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundStyle(AppColors.textSecondary)
                }

                Spacer(minLength: 12)

                Button(action: infoAction) {
                    Image(systemName: "info.circle")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(AppColors.textPrimary)
                        .frame(width: 44, height: 44)
                        .background(AppColors.surfaceSecondary)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }

            HStack(spacing: AppSpacing.small) {
                headerBadge(
                    title: "\(summary.streakDays) дней подряд",
                    systemImage: "flame.fill"
                )

                headerBadge(
                    title: "\(summary.estimatedDurationMinutes) мин",
                    systemImage: "timer"
                )
            }
        }
    }

    private func headerBadge(title: String, systemImage: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: systemImage)
                .foregroundStyle(AppColors.accent)

            Text(title)
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(AppColors.textSecondary)
        }
        .padding(.horizontal, AppSpacing.small)
        .padding(.vertical, 10)
        .background(AppColors.surface.opacity(0.9))
        .clipShape(Capsule())
    }
}
