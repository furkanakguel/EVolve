import SwiftUI
import Charts


struct ResultsDashboardView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    var hideHeader: Bool = false
    @State private var appear = false
    @State private var showBreakdown = false
    @State private var includeCarPrice = false
    
    private var result: CalculationResult? { viewModel.result }
    
    var body: some View {
        ZStack {
            AuroraBackgroundView()
            
            ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 24) {
                if !hideHeader {
                    header
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : -10)
                }
                
                if let result = result {
                    carComparisonHero
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 10)
                        .padding(.bottom, 8)
                    
                    calculationModeToggle
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 10)
                        .padding(.bottom, 4)
                    
                    // bi ara burayı refactor etmek lazım
                    heroSavingsSection(result: result)
                        .opacity(appear ? 1 : 0)
                        .scaleEffect(appear ? 1.0 : 0.96)
                    
                    HStack(spacing: 16) {
                        timeSavingsCard(result: result)
                        perKmCard(result: result)
                    }
                    .padding(.horizontal, 24)
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : 20)
                    
                    tcoChartSection(result: result)
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 30)
                    
                    insightCard(result: result)
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 35)
                    
                    Button {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            showBreakdown.toggle()
                        }
                    } label: {
                        HStack(spacing: 8) {
                            Text(showBreakdown ? viewModel.t(.hideDetails) : viewModel.t(.showDetails))
                            Image(systemName: showBreakdown ? "chevron.up" : "chevron.down")
                        }
                    }
                    .buttonStyle(SubtleButtonStyle())
                    .padding(.horizontal, 24)
                    .padding(.top, 8)
                    
                    if showBreakdown {
                        detailedBreakdown(result: result)
                            .transition(.asymmetric(
                                insertion: .move(edge: .top).combined(with: .opacity),
                                removal: .move(edge: .top).combined(with: .opacity)
                            ))
                    }
                    
                    // şimdilik böyle kalsın amk sonra düzeltirim
                    Button {
                        viewModel.startOver()
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.counterclockwise")
                            Text(viewModel.t(.startOver))
                        }
                    }
                    .buttonStyle(SubtleButtonStyle())
                    .padding(.horizontal, 24)
                    .padding(.top, 8)
                }
                
                Spacer(minLength: 80)
            }
            .padding(.top, 16)
        }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.1)) {
                appear = true
            }
        }
    }
    
    
    private var header: some View {
        HStack {
            Button {
                viewModel.goBack()
            } label: {
                Image(systemName: "arrow.left")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(DS.textPrimary)
                    .frame(width: 44, height: 44)
                    .background(DS.surfaceRaised)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(DS.surfaceBorder, lineWidth: 1))
            }
            
            Spacer()
            
            Text(viewModel.t(.resultsTitle))
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textPrimary)
                .textCase(.uppercase)
                .tracking(2)
        }
        .padding(.horizontal, 24)
    }
    
    // state patlarsa burdan
    
    private var carComparisonHero: some View {
        HStack(spacing: 16) {
            if let iceBrand = viewModel.selectedICEBrand, let iceModel = viewModel.selectedICEModel {
                carProfileCard(brand: iceBrand, model: iceModel, isEV: false)
            }
            
            Text("VS")
                .font(.system(size: 14, weight: .black, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .padding(8)
                .background(DS.surfaceBorder)
                .clipShape(Circle())
            
            if let evBrand = viewModel.selectedEVBrand, let evModel = viewModel.selectedEVModel {
                carProfileCard(brand: evBrand, model: evModel, isEV: true)
            }
        }
        .padding(.horizontal, 24)
    }

    private func carProfileCard(brand: CarBrand, model: CarModel, isEV: Bool) -> some View {
        VStack(spacing: 12) {
            HStack(spacing: 6) {
                AsyncImage(url: URL(string: "https://www.google.com/s2/favicons?domain=\(brand.logoDomain)&sz=128")) { phase in
                    if case .success(let image) = phase {
                        image.resizable().scaledToFit().frame(width: 24, height: 24)
                    } else {
                        Image(systemName: "car.circle.fill").font(.system(size: 24)).foregroundStyle(DS.textSecondary)
                    }
                }
                Text(brand.name)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
            }
            
            AsyncImage(url: URL(string: model.imageUrl)) { phase in
                if case .success(let image) = phase {
                    image.resizable().scaledToFit().frame(height: 70)
                } else {
                    ZStack {
                        Color.clear.frame(height: 70)
                        Image(systemName: "car.side.fill").font(.system(size: 30)).foregroundStyle(DS.textTertiary)
                    }
                }
            }
            
            Text(model.name)
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textPrimary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .padding(.horizontal, 8)
        .card()
        // uykusuzluktan ne yazdığımı bilmiyorum
        .overlay(
            RoundedRectangle(cornerRadius: DS.radiusM, style: .continuous)
                .stroke(isEV ? DS.accent.opacity(0.5) : .clear, lineWidth: 2)
        )
    }

    // bi ara burayı refactor etmek lazım
    
    private var calculationModeToggle: some View {
        HStack {
            Text(viewModel.t(.operatingCostOnly))
                .font(.system(size: 12, weight: includeCarPrice ? .medium : .bold, design: .rounded))
                .foregroundColor(includeCarPrice ? DS.textTertiary : DS.textPrimary)
            
            Toggle("", isOn: $includeCarPrice)
                .labelsHidden()
                .tint(DS.accent)
            
            Text(viewModel.t(.includeCarPrice))
                .font(.system(size: 12, weight: includeCarPrice ? .bold : .medium, design: .rounded))
                .foregroundColor(includeCarPrice ? DS.textPrimary : DS.textTertiary)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 24)
        .background(DS.surface)
        .clipShape(Capsule())
        .overlay(Capsule().stroke(DS.surfaceBorder, lineWidth: 1))
    }
    
    
    private func heroSavingsSection(result: CalculationResult) -> some View {
        let activeSavings = includeCarPrice ? result.totalTCOSavings : result.totalOperatingSavings
        let iceCost = includeCarPrice ? result.iceTotalCost : result.iceOperatingCost
        let evCost = includeCarPrice ? result.evTotalCost : result.evOperatingCost
        
        let isEvBetter = activeSavings >= 0
        let savingsLabel = isEvBetter ? viewModel.t(.totalEvSavings) : viewModel.t(.totalIceAdvantage)
        let annualSavings = abs(activeSavings) / viewModel.parameters.yearsOfOwnership
        let years = Int(viewModel.parameters.yearsOfOwnership)
        let totalKm = Int(result.totalMileage)
        
        return VStack(alignment: .center, spacing: 16) {
            // valla çalışıyor ama nasıl ben de bilmiyorum
            Text(viewModel.t(.scenarioSummary)
                .replacingOccurrences(of: "{years}", with: "\(years)")
                .replacingOccurrences(of: "{km}", with: "\(formatCurrency(Double(totalKm)))"))
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(DS.surfaceRaised)
                .clipShape(Capsule())
            
            Text(savingsLabel)
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(isEvBetter ? DS.accent : DS.textSecondary)
                .textCase(.uppercase)
                .tracking(1.5)
                .multilineTextAlignment(.center)
            
            HStack(alignment: .top, spacing: 4) {
                Text("₺")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
                    .offset(y: 8)
                
                Text(formatCurrency(abs(activeSavings)))
                    .font(.system(size: 56, weight: .heavy, design: .rounded))
                    .foregroundStyle(DS.textPrimary)
                    .contentTransition(.numericText())
            }
            
            Text("\(viewModel.t(.annualAverageDiff))\(formatCurrency(annualSavings))")
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .offset(y: -8)
            
            HStack(spacing: 12) {
                HStack(spacing: 6) {
                    Image(systemName: "fuelpump.fill")
                        .foregroundStyle(DS.textTertiary)
                    Text("ICE: ₺\(formatCurrency(iceCost))")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.textSecondary)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(DS.surfaceRaised)
                .clipShape(Capsule())
                
                HStack(spacing: 6) {
                    Image(systemName: "bolt.car.fill")
                        .foregroundStyle(DS.accent)
                    Text("EV: ₺\(formatCurrency(evCost))")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.textPrimary)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(DS.accent.opacity(0.1))
                .clipShape(Capsule())
            }
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .card()
        .padding(.horizontal, 24)
    }
    
    // apple'ın saçma sapan view lifecycle'ı
    
    private func timeSavingsCard(result: CalculationResult) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: "clock.fill")
                .font(.system(size: 24))
                .foregroundStyle(DS.accentWarm)
            
            VStack(alignment: .leading, spacing: 2) {
                Text("\(String(format: "%.0f", result.timeSavedHours))")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textPrimary)
                Text(viewModel.t(.hours))
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
            }
            
            Text(viewModel.t(.timeSaved))
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .card()
    }
    
    private func perKmCard(result: CalculationResult) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: "point.topleft.down.curvedto.point.bottomright.up")
                .font(.system(size: 24))
                .foregroundStyle(DS.accentBlue)
            
            VStack(alignment: .leading, spacing: 2) {
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text("₺")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.textSecondary)
                    Text("\(String(format: "%.2f", result.evPerKmCost))")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.textPrimary)
                }
                Text(viewModel.t(.costPerKm))
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
            }
            
            Text("ICE: ₺\(String(format: "%.2f", result.icePerKmCost))")
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .card()
    }
    
    // valla çalışıyor ama nasıl ben de bilmiyorum
    
    private func insightCard(result: CalculationResult) -> some View {
        let iceName = viewModel.selectedICEModel?.name ?? "İçten Yanmalı"
        let evName = viewModel.selectedEVModel?.name ?? "Elektrikli"
        let years = Int(viewModel.parameters.yearsOfOwnership)
        
        let activeSavings = includeCarPrice ? result.totalTCOSavings : result.totalOperatingSavings
        let contextPrefix = includeCarPrice ? viewModel.t(.includeCarPriceContext) : viewModel.t(.operatingCostContext)
        
        let savingsText = activeSavings > 0
            ? viewModel.t(.savingsTextEv).replacingOccurrences(of: "{total}", with: "\(formatCurrency(activeSavings))").replacingOccurrences(of: "{annual}", with: "\(formatCurrency(activeSavings / Double(years)))")
            : viewModel.t(.savingsTextIce).replacingOccurrences(of: "{total}", with: "\(formatCurrency(abs(activeSavings)))")
            
        let profitWord = activeSavings > 0 ? viewModel.t(.yourProfit) : viewModel.t(.yourCost)
        let iconName = activeSavings > 0 ? "sparkles" : "exclamationmark.triangle.fill"
        let iconColor = activeSavings > 0 ? DS.accent : DS.accentWarm
        
        return VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: iconName)
                    .foregroundColor(iconColor)
                Text(viewModel.t(.evolveAnalysisTitle))
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(DS.textSecondary)
                    .textCase(.uppercase)
                    .tracking(1)
            }
            
            Text("\(contextPrefix), \(viewModel.t(.ifYouChoose)) \(evName) \(viewModel.t(.insteadOf)) \(iceName), \(viewModel.t(.inYearsOfScenario).replacingOccurrences(of: "{years}", with: "\(years)")) \(savingsText).")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(DS.textPrimary)
                .lineSpacing(6)
            
            HStack {
                Text("\(viewModel.t(.netPrefix))\(profitWord):")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(DS.textSecondary)
                Spacer()
                Text("₺\(formatCurrency(abs(activeSavings)))")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(iconColor)
                    .contentTransition(.numericText())
            }
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .card()
        .padding(.horizontal, 24)
        .animation(.default, value: includeCarPrice)
    }
    
    
    private func tcoChartSection(result: CalculationResult) -> some View {
        let iceCost = includeCarPrice ? result.iceTotalCost : result.iceOperatingCost
        let evCost = includeCarPrice ? result.evTotalCost : result.evOperatingCost
        
        return VStack(alignment: .leading, spacing: 24) {
            Text(viewModel.t(.costComparison))
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .textCase(.uppercase)
                .tracking(1.5)
            
            Chart {
                BarMark(
                    x: .value("Total", iceCost),
                    y: .value("Car", "ICE")
                )
                .foregroundStyle(DS.textSecondary)
                .annotation(position: .trailing) {
                    Text("₺\(formatCurrency(iceCost))")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.textSecondary)
                }
                
                BarMark(
                    x: .value("Total", evCost),
                    y: .value("Car", "EV")
                )
                .foregroundStyle(DS.accent)
                .annotation(position: .trailing) {
                    Text("₺\(formatCurrency(evCost))")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.textPrimary)
                }
            }
            .chartXAxis(.hidden)
            .frame(height: 100)
        }
        .padding(24)
        .card()
        .padding(.horizontal, 24)
        .animation(.default, value: includeCarPrice)
    }
    
    
    private func detailedBreakdown(result: CalculationResult) -> some View {
        VStack(spacing: 2) {
            HStack {
                Text("")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("ICE")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textTertiary)
                    .frame(width: 80, alignment: .trailing)
                Text("EV")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textTertiary)
                    .frame(width: 80, alignment: .trailing)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 8)
            
            VStack(spacing: 0) {
                breakdownRow(title: viewModel.t(.fuelEnergy), ice: result.iceFuelCost, ev: result.evEnergyCost)
                breakdownRow(title: viewModel.t(.annualMaintenance), ice: result.iceMaintenanceCost, ev: result.evMaintenanceCost)
                
                if includeCarPrice {
                    Divider()
                        .background(DS.surfaceBorder)
                        .padding(.vertical, 4)
                        
                    breakdownRow(title: viewModel.t(.tax), ice: result.iceTaxCost, ev: result.evTaxCost)
                    breakdownRow(title: viewModel.t(.insurance), ice: result.iceInsuranceCost, ev: result.evInsuranceCost)
                    
                    Divider()
                        .background(DS.surfaceBorder)
                        .padding(.vertical, 4)
                        
                    breakdownRow(title: viewModel.t(.carPriceAndDepreciation), ice: result.iceDepreciationCost, ev: result.evDepreciationCost)
                    breakdownRow(title: viewModel.t(.homeChargerInstallBreakdown), ice: 0, ev: result.evHomeChargerCost)
                }
                
                Divider().background(DS.surfaceBorder).padding(.horizontal, 20).padding(.top, 8)
                
                HStack {
                    Text(viewModel.t(.total))
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    let iceCost = includeCarPrice ? result.iceTotalCost : result.iceOperatingCost
                    let evCost = includeCarPrice ? result.evTotalCost : result.evOperatingCost
                    
                    Text(formatCurrency(iceCost))
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.textSecondary)
                        .frame(width: 80, alignment: .trailing)
                    
                    Text(formatCurrency(evCost))
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.accent)
                        .frame(width: 80, alignment: .trailing)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            }
            .card()
            .padding(.horizontal, 24)
        }
        .animation(.default, value: includeCarPrice)
    }
    
    private func breakdownRow(title: String, ice: Double, ev: Double) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(DS.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("₺\(formatCurrency(ice))")
                .font(.system(size: 13, weight: .semibold, design: .monospaced))
                .foregroundStyle(DS.textSecondary)
                .frame(width: 80, alignment: .trailing)
            
            Text("₺\(formatCurrency(ev))")
                .font(.system(size: 13, weight: .bold, design: .monospaced))
                .foregroundStyle(ev > 0 ? DS.accent : DS.textTertiary)
                .frame(width: 80, alignment: .trailing)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
    
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        formatter.groupingSeparator = "."
        formatter.decimalSeparator = ","
        return formatter.string(from: NSNumber(value: value)) ?? "\(Int(value))"
    }
}
