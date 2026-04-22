import SwiftUI

struct ProgressCardView: View {
    let progress: ProgressInfo

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {
            VStack(alignment: .leading, spacing: AppSpacing.xSmall) {
                Text("Прогресс к цели")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(AppColors.textPrimary)

                Text(progress.highlightText)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(AppColors.textSecondary)
            }

            VStack(alignment: .leading, spacing: AppSpacing.small) {
                HStack {
                    Text("\(progress.completedRepetitions.formatted()) / \(progress.targetRepetitions.formatted())")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundStyle(AppColors.textPrimary)

                    Spacer()

                    Text("\(Int(progress.completionRatio * 100))%")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(AppColors.accent)
                }

                ProgressView(value: progress.completionRatio)
                    .tint(AppColors.accent)
                    .scaleEffect(x: 1, y: 1.7, anchor: .center)

                HStack {
                    Text(progress.weeklySummary)
                    Spacer()
                    Text("Осталось \(progress.remainingRepetitions.formatted())")
                }
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(AppColors.textTertiary)
            }
        }
        .padding(AppSpacing.large)
        .dashboardCard(background: AppColors.surface)
    }
}
