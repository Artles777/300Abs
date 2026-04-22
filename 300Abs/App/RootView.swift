import SwiftUI

struct RootView: View {
    @StateObject private var homeViewModel: HomeViewModel

    init(homeRepository: any HomeRepository = MockHomeRepository()) {
        _homeViewModel = StateObject(
            wrappedValue: HomeViewModel(repository: homeRepository)
        )
    }

    var body: some View {
        HomeView(viewModel: homeViewModel)
    }
}

#Preview {
    RootView()
}
