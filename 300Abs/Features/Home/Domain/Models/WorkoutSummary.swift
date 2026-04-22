import Foundation

struct WorkoutSummary: Equatable, Sendable {
    let programTitle: String
    let planTitle: String
    let premiumTitle: String
    let premiumSubtitle: String
    let totalWorkouts: Int
    let currentLevel: Int
    let statusTitle: String
    let statusValue: String
    let streakDays: Int
    let estimatedDurationMinutes: Int
}
