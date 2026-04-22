import SwiftUI

enum HomeTab: CaseIterable, Hashable {
    case plan
    case report
    case more
    case settings

    var title: String {
        switch self {
        case .plan: "План"
        case .report: "Отчёт"
        case .more: "Ещё"
        case .settings: "Настройки"
        }
    }

    var systemImage: String {
        switch self {
        case .plan: "square.grid.2x2"
        case .report: "chart.bar"
        case .more: "ellipsis.circle"
        case .settings: "gearshape"
        }
    }

    var selectedSystemImage: String {
        switch self {
        case .plan: "square.grid.2x2.fill"
        case .report: "chart.bar.fill"
        case .more: "ellipsis.circle.fill"
        case .settings: "gearshape.fill"
        }
    }
}

struct HomeTabBarView: View {
    @Binding var selection: HomeTab
    let onSelect: (HomeTab) -> Void

    var body: some View {
        HStack(spacing: AppSpacing.small) {
            ForEach(HomeTab.allCases, id: \.self) { tab in
                Button {
                    onSelect(tab)
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: selection == tab ? tab.selectedSystemImage : tab.systemImage)
                            .font(.system(size: 17, weight: .semibold))

                        Text(tab.title)
                            .font(.system(size: 10, weight: .semibold, design: .rounded))
                            .lineLimit(1)
                            .minimumScaleFactor(0.85)
                    }
                    .foregroundStyle(selection == tab ? AppColors.accent : AppColors.textTertiary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(selection == tab ? AppColors.surfaceTertiary : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(6)
        .background(.ultraThinMaterial)
        .dashboardCard(background: AppColors.surface.opacity(0.92), cornerRadius: 24)
        .padding(.horizontal, AppSpacing.large)
        .padding(.top, 6)
    }
}
