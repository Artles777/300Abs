import SwiftUI

struct NextWorkoutCardView: View {
    let workout: NextWorkout
    let action: () -> Void

    private static let numericDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter
    }()

    private static let shortDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "d MMM"
        return formatter
    }()

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {
            HStack(alignment: .top, spacing: AppSpacing.medium) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Следующая тренировка")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(AppColors.textPrimary)

                    Text(Self.numericDateFormatter.string(from: workout.date))
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(AppColors.textSecondary)
                }

                Spacer(minLength: 12)

                VStack(spacing: 4) {
                    Text(Self.shortDateFormatter.string(from: workout.date))
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(AppColors.accent)

                    Text("~\(workout.estimatedDurationMinutes) мин")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(AppColors.textTertiary)
                }
                .padding(.horizontal, AppSpacing.small)
                .padding(.vertical, 10)
                .background(AppColors.surfaceSecondary)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            }

            HStack(spacing: AppSpacing.small) {
                workoutBadge("Уровень \(workout.level)")
                workoutBadge("День \(workout.day)")
                workoutBadge("\(workout.setCount) подходов")
            }

            VStack(alignment: .leading, spacing: AppSpacing.xSmall) {
                Text(workout.focusArea)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(AppColors.textPrimary)

                Text(workout.repetitionsDescription)
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundStyle(AppColors.textSecondary)
                    .lineSpacing(2)
            }

            HStack {
                Spacer()

                Button("Изменить", action: action)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .foregroundStyle(AppColors.textPrimary)
                    .padding(.horizontal, AppSpacing.large)
                    .padding(.vertical, 12)
                    .background(AppColors.surfaceSecondary)
                    .clipShape(Capsule())
            }
        }
        .padding(AppSpacing.large)
        .dashboardCard(background: AppColors.surface)
        .accessibilityIdentifier("home.nextWorkoutCard")
    }

    private func workoutBadge(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 13, weight: .semibold, design: .rounded))
            .foregroundStyle(AppColors.textSecondary)
            .padding(.horizontal, AppSpacing.small)
            .padding(.vertical, 10)
            .background(AppColors.surfaceSecondary)
            .clipShape(Capsule())
    }
}
