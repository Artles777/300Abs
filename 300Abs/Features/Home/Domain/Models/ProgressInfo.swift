import Foundation

struct ProgressInfo: Equatable, Sendable {
    let completedRepetitions: Int
    let targetRepetitions: Int
    let weeklySummary: String
    let highlightText: String

    var completionRatio: Double {
        guard targetRepetitions > 0 else {
            return 0
        }

        return min(max(Double(completedRepetitions) / Double(targetRepetitions), 0), 1)
    }

    var remainingRepetitions: Int {
        max(targetRepetitions - completedRepetitions, 0)
    }
}
