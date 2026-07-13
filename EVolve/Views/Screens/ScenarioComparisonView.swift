import SwiftUI

struct ScenarioComparisonView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                
                // çalışıyor ellemeyin
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.t(.monthlyBudgetTitle))
                        .font(.system(size: 24, weight: .heavy, design: .rounded))
                        .foregroundColor(DS.textPrimary)
                    
                    Text(viewModel.t(.monthlyBudgetSubtitle))
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(DS.textSecondary)
                        .lineSpacing(4)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                
                VStack(spacing: 16) {
                    
                    // 1. Current Scenario
                    if let currentRes = viewModel.getHypotheticalResult(parameters: viewModel.parameters, mileage: viewModel.parsedMileage) {
                        ScenarioCardView(
                            title: viewModel.t(.scenarioCurrentTitle),
                            subtitle: String(format: viewModel.t(.scenarioCurrentSubtitle), formatValue(viewModel.parsedMileage), String(format: "%.0f", viewModel.parameters.evHomeChargingRatio)),
                            iconName: "house.fill",
                            iconColor: DS.accent,
                            iceCost: currentRes.iceOperatingCost / (currentRes.yearsOfOwnership * 12),
                            evCost: currentRes.evOperatingCost / (currentRes.yearsOfOwnership * 12),
                            savings: currentRes.totalOperatingSavings / (currentRes.yearsOfOwnership * 12),
                            isWarning: false
                        )
                    }
                    
                    // 2. Public Charging Only
                    let publicParams = modifyParams(viewModel.parameters, modifier: { $0.evHomeChargingRatio = 0 })
                    if let publicRes = viewModel.getHypotheticalResult(parameters: publicParams, mileage: viewModel.parsedMileage) {
                        let savings = publicRes.totalOperatingSavings / (publicRes.yearsOfOwnership * 12)
                        ScenarioCardView(
                            title: viewModel.t(.scenarioPublicTitle),
                            subtitle: viewModel.t(.scenarioPublicSubtitle),
                            iconName: "bolt.fill",
                            iconColor: DS.accentWarm,
                            iceCost: publicRes.iceOperatingCost / (publicRes.yearsOfOwnership * 12),
                            evCost: publicRes.evOperatingCost / (publicRes.yearsOfOwnership * 12),
                            savings: savings,
                            isWarning: savings < 0
                        )
                    }
                    
                    // 3. High Mileage (+50%)
                    let highMileage = viewModel.parsedMileage * 1.5
                    if let highMileageRes = viewModel.getHypotheticalResult(parameters: viewModel.parameters, mileage: highMileage) {
                        ScenarioCardView(
                            title: viewModel.t(.scenarioHighMileageTitle),
                            subtitle: String(format: viewModel.t(.scenarioHighMileageSubtitle), formatValue(highMileage)),
                            iconName: "map.fill",
                            iconColor: DS.textPrimary,
                            iceCost: highMileageRes.iceOperatingCost / (highMileageRes.yearsOfOwnership * 12),
                            evCost: highMileageRes.evOperatingCost / (highMileageRes.yearsOfOwnership * 12),
                            savings: highMileageRes.totalOperatingSavings / (highMileageRes.yearsOfOwnership * 12),
                            isWarning: false,
                            isHighlighted: true
                        )
                    }
                    
                }
                .padding(.horizontal, 24)
                
                let publicParams = modifyParams(viewModel.parameters, modifier: { $0.evHomeChargingRatio = 0 })
                if let publicRes = viewModel.getHypotheticalResult(parameters: publicParams, mileage: viewModel.parsedMileage),
                   let highMileageRes = viewModel.getHypotheticalResult(parameters: viewModel.parameters, mileage: viewModel.parsedMileage * 1.5) {
                    
                    let publicSavings = publicRes.totalOperatingSavings / (publicRes.yearsOfOwnership * 12)
                    let highMileageSavings = highMileageRes.totalOperatingSavings / (highMileageRes.yearsOfOwnership * 12)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(viewModel.t(.smartDecisionSummary).uppercased())
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .foregroundColor(DS.accent)
                        
                        if publicSavings > 0 {
                            Text(String(format: viewModel.t(.publicChargingProfit), formatValue(publicSavings), formatValue(highMileageSavings)))
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(DS.textPrimary)
                                .lineSpacing(4)
                        } else {
                            Text(String(format: viewModel.t(.publicChargingLoss), formatValue(abs(publicSavings))))
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(DS.textPrimary)
                                .lineSpacing(4)
                        }
                    }
                    .padding(20)
                    .background(DS.surfaceRaised)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(DS.surfaceBorder, lineWidth: 1)
                    )
                    .overlay(
                        Rectangle()
                            .fill(DS.accent)
                            .frame(width: 4)
                            .padding(.vertical, 16),
                        alignment: .leading
                    )
                    .padding(.horizontal, 24)
                }
                
                Spacer().frame(height: 80)
            }
        }
    }
    
    private func modifyParams(_ params: UserParameters, modifier: (inout UserParameters) -> Void) -> UserParameters {
        var copy = params
        modifier(&copy)
        return copy
    }
    
    private func formatValue(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }
}

struct ScenarioCardView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    
    let title: String
    let subtitle: String
    let iconName: String
    let iconColor: Color
    let iceCost: Double
    let evCost: Double
    let savings: Double
    let isWarning: Bool
    var isHighlighted: Bool = false
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(DS.surfaceRaised)
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: iconName)
                        .font(.system(size: 20))
                        .foregroundColor(iconColor)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(DS.textPrimary)
                    
                    Text(subtitle)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(DS.textSecondary)
                }
                
                Spacer()
            }
            
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 4) {
                        Image(systemName: "fuelpump.fill")
                            .font(.system(size: 12))
                        Text(viewModel.t(.iceVehicle))
                    }
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(DS.textSecondary)
                    
                    Text("₺\(formatValue(iceCost))")
                        .font(.system(size: 18, weight: .bold, design: .monospaced))
                        .foregroundColor(DS.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(DS.surfaceRaised)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                
                // valla çalışıyor ama nasıl ben de bilmiyorum
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 4) {
                        Image(systemName: "bolt.car.fill")
                            .font(.system(size: 12))
                            .foregroundColor(DS.accent)
                        Text(viewModel.t(.evVehicle))
                    }
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(DS.textPrimary)
                    
                    Text("₺\(formatValue(evCost))")
                        .font(.system(size: 18, weight: .bold, design: .monospaced))
                        .foregroundColor(DS.textPrimary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(DS.accent.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            
            Divider()
                .background(DS.surfaceBorder)
            
            HStack {
                Text(viewModel.t(.monthlyDiff))
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(DS.textTertiary)
                
                Spacer()
                
                HStack(spacing: 6) {
                    if isWarning {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.system(size: 14))
                            .foregroundColor(DS.accentWarm)
                    }
                    
                    let isEvBetter = savings >= 0
                    let sign = isEvBetter ? "+" : "-"
                    
                    Text("\(sign)₺\(formatValue(abs(savings)))")
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundColor(isEvBetter ? DS.accent : DS.textSecondary)
                }
            }
        }
        .padding(20)
        .background(DS.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(isHighlighted ? DS.accent.opacity(0.3) : DS.surfaceBorder, lineWidth: 1)
        )
    }
    
    private func formatValue(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }
}
