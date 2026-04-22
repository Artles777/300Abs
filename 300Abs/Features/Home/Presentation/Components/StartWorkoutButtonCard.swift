import SwiftUI

struct StartWorkoutButtonCard: View {
    let summary: WorkoutSummary
    let nextWorkout: NextWorkout
    let action: () -> Void

    var body: some View {
        VStack(spacing: AppSpacing.large) {
            Button(action: action) {
                VStack(spacing: AppSpacing.medium) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [AppColors.accent, AppColors.accentStrong],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 160, height: 160)

                        Circle()
                            .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                            .frame(width: 160, height: 160)

                        Image(systemName: "play.fill")
                            .font(.system(size: 46, weight: .bold))
                            .foregroundStyle(AppColors.background)
                            .offset(x: 4)
                    }
                    .shadow(color: AppColors.accentStrong.opacity(0.35), radius: 24, x: 0, y: 18)

                    VStack(spacing: AppSpacing.xSmall) {
                        Text("Старт тренировки")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundStyle(AppColors.textPrimary)

                        Text("Уровень \(nextWorkout.level) • День \(nextWorkout.day) • ~\(summary.estimatedDurationMinutes) минут")
                            .font(.system(size: 15, weight: .medium, design: .rounded))
                            .foregroundStyle(AppColors.textSecondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, AppSpacing.xLarge)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("home.startWorkoutButton")

            HStack(spacing: AppSpacing.small) {
                quickMetric(title: "\(nextWorkout.setCount) подходов", systemImage: "repeat")
                quickMetric(title: nextWorkout.focusArea, systemImage: "figure.core.training")
            }
        }
        .padding(AppSpacing.xLarge)
        .dashboardCard(background: AppColors.backgroundSecondary)
    }

    private func quickMetric(title: String, systemImage: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: systemImage)
                .foregroundStyle(AppColors.accent)

            Text(title)
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(AppColors.textSecondary)
                .lineLimit(1)
        }
        .padding(.horizontal, AppSpacing.small)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(AppColors.surface)
        .clipShape(Capsule())
    }
}
