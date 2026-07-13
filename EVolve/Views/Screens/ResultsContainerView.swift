import SwiftUI

enum ResultsTab {
    case decisionCenter
    case detailedAnalysis
    case scenarioComparison
    case chargingPlan
    case monthlyBudget
}

struct ResultsContainerView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    @State private var selectedTab: ResultsTab = .decisionCenter
    @Namespace private var namespace
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button {
                    withAnimation {
                        viewModel.currentScreen = .selection
                    }
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(DS.textPrimary)
                        .frame(width: 44, height: 44)
                        .background(DS.surface)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(DS.surfaceBorder, lineWidth: 0.5))
                }
                
                Spacer()
                
                HStack(spacing: 24) {

                    
                    Button {
                        viewModel.showParameterSheet = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 20))
                            .foregroundStyle(DS.textSecondary)
                            .frame(width: 44, height: 44)
                            .background(DS.surface)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(DS.surfaceBorder, lineWidth: 0.5))
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)
            
            HStack(spacing: 0) {
                tabButton(title: viewModel.t(.decisionCenterTab), tab: .decisionCenter)
                tabButton(title: viewModel.t(.detailedAnalysisTab), tab: .detailedAnalysis)
                tabButton(title: viewModel.t(.scenarioComparisonTab), tab: .scenarioComparison)
                tabButton(title: viewModel.t(.chargingPlanTab), tab: .chargingPlan)
                tabButton(title: viewModel.t(.monthlyBudgetTab), tab: .monthlyBudget)
            }
            .background(DS.surfaceRaised)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(DS.surfaceBorder, lineWidth: 0.5))
            .padding(.horizontal, 24)
            .padding(.top, 16)
            .padding(.bottom, 8)
            
            TabView(selection: $selectedTab) {
                DecisionCenterView()
                    .tag(ResultsTab.decisionCenter)
                
                ResultsDashboardView(hideHeader: true)
                    .tag(ResultsTab.detailedAnalysis)
                    
                ScenarioComparisonView()
                    .tag(ResultsTab.scenarioComparison)
                    
                if let _ = viewModel.result {
                    ChargingPlannerView(parameters: viewModel.parameters)
                        .tag(ResultsTab.chargingPlan)
                }
                
                MonthlyBudgetView()
                    .tag(ResultsTab.monthlyBudget)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: selectedTab)
        }
        .sheet(isPresented: $viewModel.showParameterSheet) {
            ParameterEditSheet()
                .environmentObject(viewModel)
        }
    }
    
    private func tabButton(title: String, tab: ResultsTab) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selectedTab = tab
            }
        } label: {
            Text(title)
                .font(.system(size: 14, weight: selectedTab == tab ? .bold : .medium, design: .rounded))
                .foregroundColor(selectedTab == tab ? DS.textPrimary : DS.textTertiary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    ZStack {
                        if selectedTab == tab {
                            Capsule()
                                .fill(DS.surface)
                                .shadow(color: Color.black.opacity(0.1), radius: 4, y: 2)
                                .matchedGeometryEffect(id: "ActiveTab", in: namespace)
                        }
                    }
                )
        }
    }
}
