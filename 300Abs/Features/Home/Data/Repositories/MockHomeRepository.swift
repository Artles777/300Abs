import Foundation

struct MockHomeRepository: HomeRepository {
    private let dataSource: FakeHomeDataSource

    init(dataSource: FakeHomeDataSource = FakeHomeDataSource()) {
        self.dataSource = dataSource
    }

    func fetchDashboard() async throws -> HomeDashboard {
        dataSource.makeDashboard()
    }
}
