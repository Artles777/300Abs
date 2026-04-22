import XCTest
@testable import _00Abs

@MainActor
final class HomeViewModelTests: XCTestCase {
    func testLoadIfNeededPopulatesDashboardFromRepository() async {
        let viewModel = HomeViewModel(repository: MockHomeRepository())

        await viewModel.loadIfNeeded()

        XCTAssertEqual(viewModel.dashboard?.summary.programTitle, "300 Пресс")
        XCTAssertEqual(viewModel.dashboard?.summary.totalWorkouts, 64)
        XCTAssertEqual(viewModel.dashboard?.progress.targetRepetitions, 300)
        XCTAssertEqual(viewModel.dashboard?.nextWorkout.day, 2)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testReloadKeepsMockDataAvailable() async {
        let viewModel = HomeViewModel(repository: MockHomeRepository())

        await viewModel.loadIfNeeded()
        let initialDashboard = viewModel.dashboard

        await viewModel.reload()

        XCTAssertEqual(viewModel.dashboard, initialDashboard)
    }
}
