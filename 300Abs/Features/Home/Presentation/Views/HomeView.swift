import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel

    @State private var selectedTab: HomeTab = .plan
    @State private var placeholderAlert: PlaceholderAlert?

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            backgroundGlow

            content
        }
        .task {
            await viewModel.loadIfNeeded()
        }
        .safeAreaInset(edge: .bottom) {
            HomeTabBarView(selection: $selectedTab, onSelect: handleTabSelection)
                .padding(.bottom, 4)
        }
        .alert(item: $placeholderAlert) { alert in
            Alert(
                title: Text(alert.title),
                message: Text(alert.message),
                dismissButton: .default(Text("Понятно"))
            )
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.dashboard == nil {
            ProgressView()
                .tint(AppColors.accent)
        } else if let dashboard = viewModel.dashboard {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppSpacing.large) {
                    DashboardHeaderView(
                        summary: dashboard.summary,
                        infoAction: {
                            presentPlaceholder(
                                title: "О программе",
                                message: "Экран с описанием плана подключим на следующем этапе."
                            )
                        }
                    )

                    StartWorkoutButtonCard(
                        summary: dashboard.summary,
                        nextWorkout: dashboard.nextWorkout,
                        action: {
                            presentPlaceholder(
                                title: "Старт тренировки",
                                message: "Логику запуска тренировки подключим следующим шагом."
                            )
                        }
                    )

                    PremiumBannerView(
                        title: dashboard.summary.premiumTitle,
                        subtitle: dashboard.summary.premiumSubtitle,
                        action: {
                            presentPlaceholder(
                                title: "Премиум",
                                message: "Экран подписки пока остаётся моковым."
                            )
                        }
                    )

                    NextWorkoutCardView(
                        workout: dashboard.nextWorkout,
                        action: {
                            presentPlaceholder(
                                title: "Следующая тренировка",
                                message: "Редактирование тренировки добавим следующим этапом."
                            )
                        }
                    )

                    statsSection(for: dashboard.summary)

                    ProgressCardView(progress: dashboard.progress)
                }
                .padding(.horizontal, AppSpacing.large)
                .padding(.top, AppSpacing.large)
                .padding(.bottom, 120)
            }
        } else {
            VStack(spacing: AppSpacing.medium) {
                Image(systemName: "wifi.exclamationmark")
                    .font(.system(size: 34, weight: .semibold))
                    .foregroundStyle(AppColors.accent)

                Text("Не удалось загрузить экран")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(AppColors.textPrimary)

                Text(viewModel.errorMessage ?? "Повторите попытку позже.")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)

                Button("Повторить") {
                    Task {
                        await viewModel.reload()
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(AppColors.accentStrong)
            }
            .padding(AppSpacing.xxLarge)
        }
    }

    private var backgroundGlow: some View {
        VStack {
            Ellipse()
                .fill(
                    RadialGradient(
                        colors: [
                            AppColors.accentMuted.opacity(0.9),
                            AppColors.background.opacity(0)
                        ],
                        center: .center,
                        startRadius: 40,
                        endRadius: 320
                    )
                )
                .frame(height: 240)
                .blur(radius: 12)

            Spacer()
        }
        .ignoresSafeArea()
    }

    private func statsSection(for summary: WorkoutSummary) -> some View {
        return VStack(alignment: .leading, spacing: AppSpacing.medium) {
            Text("Статистика")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(AppColors.textPrimary)

            ViewThatFits(in: .horizontal) {
                HStack(spacing: AppSpacing.small) {
                    totalWorkoutsCard(for: summary, style: .compact)
                    currentLevelCard(for: summary, style: .compact)
                    statusCard(for: summary, style: .compact)
                }

                VStack(spacing: AppSpacing.small) {
                    HStack(spacing: AppSpacing.small) {
                        totalWorkoutsCard(for: summary, style: .compact)
                        currentLevelCard(for: summary, style: .compact)
                    }

                    statusCard(for: summary, style: .compact)
                }
            }
        }
    }

    private func totalWorkoutsCard(
        for summary: WorkoutSummary,
        style: StatCardView.LayoutStyle
    ) -> some View {
        StatCardView(
            title: "Тренировок",
            value: summary.totalWorkouts.formatted(),
            systemImage: "figure.strengthtraining.traditional",
            style: style
        )
    }

    private func currentLevelCard(
        for summary: WorkoutSummary,
        style: StatCardView.LayoutStyle
    ) -> some View {
        StatCardView(
            title: "Текущий уровень",
            value: summary.currentLevel.formatted(),
            systemImage: "chart.line.uptrend.xyaxis",
            style: style
        )
    }

    private func statusCard(
        for summary: WorkoutSummary,
        style: StatCardView.LayoutStyle
    ) -> some View {
        StatCardView(
            title: summary.statusTitle,
            value: summary.statusValue,
            systemImage: "heart.text.square",
            style: style
        )
    }

    private func handleTabSelection(_ tab: HomeTab) {
        if tab == .plan {
            selectedTab = .plan
            return
        }

        presentPlaceholder(
            title: tab.title,
            message: "Раздел появится на следующем этапе разработки."
        )
    }

    private func presentPlaceholder(title: String, message: String) {
        placeholderAlert = PlaceholderAlert(title: title, message: message)
    }
}

private struct PlaceholderAlert: Identifiable {
    let id = UUID()
    let title: String
    let message: String
}

#Preview {
    RootView()
}
