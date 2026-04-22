import Foundation

struct FakeHomeDataSource {
    private let calendar = Calendar(identifier: .gregorian)

    func makeDashboard() -> HomeDashboard {
        HomeDashboard(
            summary: WorkoutSummary(
                programTitle: "300 Пресс",
                planTitle: "План на силу корпуса",
                premiumTitle: "Премиум",
                premiumSubtitle: "Персональные планы, отдых между подходами и расширенная аналитика",
                totalWorkouts: 64,
                currentLevel: 7,
                statusTitle: "Статус",
                statusValue: "В тонусе",
                streakDays: 5,
                estimatedDurationMinutes: 14
            ),
            progress: ProgressInfo(
                completedRepetitions: 218,
                targetRepetitions: 300,
                weeklySummary: "Неделя: 4 из 5 тренировок",
                highlightText: "До цели осталось 82 повторения"
            ),
            nextWorkout: NextWorkout(
                date: calendar.date(from: DateComponents(year: 2026, month: 4, day: 24)) ?? .now,
                level: 7,
                day: 2,
                repetitions: [14, 18, 18, 16, 14, 12],
                focusArea: "Нижний пресс и контроль дыхания",
                estimatedDurationMinutes: 14
            )
        )
    }
}
