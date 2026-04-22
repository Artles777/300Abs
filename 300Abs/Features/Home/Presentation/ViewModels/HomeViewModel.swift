import Combine
import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var dashboard: HomeDashboard?
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let repository: any HomeRepository
    private var hasLoaded = false

    init(repository: any HomeRepository) {
        self.repository = repository
    }

    func loadIfNeeded() async {
        guard !hasLoaded else {
            return
        }

        await load()
    }

    func reload() async {
        hasLoaded = false
        await load()
    }

    private func load() async {
        isLoading = true
        errorMessage = nil

        do {
            dashboard = try await repository.fetchDashboard()
            hasLoaded = true
        } catch {
            errorMessage = "Не удалось загрузить стартовый экран"
        }

        isLoading = false
    }
}
