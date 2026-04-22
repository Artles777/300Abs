import Foundation

struct NextWorkout: Equatable, Sendable {
    let date: Date
    let level: Int
    let day: Int
    let repetitions: [Int]
    let focusArea: String
    let estimatedDurationMinutes: Int

    var repetitionsDescription: String {
        repetitions
            .map(String.init)
            .joined(separator: "  ")
    }

    var setCount: Int {
        repetitions.count
    }
}
