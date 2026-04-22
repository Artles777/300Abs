import Foundation

protocol HomeRepository {
    func fetchDashboard() async throws -> HomeDashboard
}
