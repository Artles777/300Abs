import Foundation

struct HomeDashboard: Equatable, Sendable {
    let summary: WorkoutSummary
    let progress: ProgressInfo
    let nextWorkout: NextWorkout
}
