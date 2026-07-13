import SwiftUI

struct MonthlyBudgetView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.t(.monthlyBudgetTitle))
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text(viewModel.t(.monthlyBudgetSubtitle))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                
                if let result = viewModel.result {
                    let evMonthly = result.evOperatingCost / Double(result.yearsOfOwnership) / 12.0
                    let iceMonthly = result.iceOperatingCost / Double(result.yearsOfOwnership) / 12.0
                    let savings = iceMonthly - evMonthly
                    
                    let isProfit = savings > 0
                    let trText = isProfit ? "Aylık Net Tasarrufunuz" : "Aylık Net Zararınız"
                    let enText = isProfit ? "Monthly Net Savings" : "Monthly Net Loss"
                    let savingsText = viewModel.localization.current == .turkish ? trText : enText
                    
                    VStack(spacing: 12) {
                        Text(viewModel.t(.monthlyDiff).uppercased())
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(isProfit ? DS.accent : DS.accentWarm)
                        
                        Text("₺\(Int(abs(savings)))")
                            .font(.system(size: 48, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: (isProfit ? DS.accent : DS.accentWarm).opacity(0.5), radius: 10, x: 0, y: 5)
                        
                        Text(savingsText)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(24)
                    .frame(maxWidth: .infinity)
                    .background(
                        LinearGradient(colors: [
                            (isProfit ? DS.accent : DS.accentWarm).opacity(0.15),
                            Color.black.opacity(0.5)
                        ], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke((isProfit ? DS.accent : DS.accentWarm).opacity(0.3), lineWidth: 1)
                    )
                    .padding(.horizontal)
                    
                    VStack(spacing: 0) {
                        budgetRow(
                            title: viewModel.t(.monthlyFuel),
                            icon: "fuelpump.fill",
                            iceCost: result.iceFuelCost / Double(result.yearsOfOwnership) / 12.0,
                            evCost: result.evEnergyCost / Double(result.yearsOfOwnership) / 12.0,
                            color: .orange
                        )
                        Divider().background(DS.surfaceBorder)
                        budgetRow(
                            title: viewModel.t(.monthlyMaintenance),
                            icon: "wrench.and.screwdriver.fill",
                            iceCost: result.iceMaintenanceCost / Double(result.yearsOfOwnership) / 12.0,
                            evCost: result.evMaintenanceCost / Double(result.yearsOfOwnership) / 12.0,
                            color: .gray
                        )
                        Divider().background(DS.surfaceBorder)
                        budgetRow(
                            title: viewModel.t(.monthlyTax),
                            icon: "doc.text.fill",
                            iceCost: result.iceTaxCost / Double(result.yearsOfOwnership) / 12.0,
                            evCost: result.evTaxCost / Double(result.yearsOfOwnership) / 12.0,
                            color: .blue
                        )
                        Divider().background(DS.surfaceBorder)
                        budgetRow(
                            title: viewModel.t(.monthlyInsurance),
                            icon: "shield.fill",
                            iceCost: result.iceInsuranceCost / Double(result.yearsOfOwnership) / 12.0,
                            evCost: result.evInsuranceCost / Double(result.yearsOfOwnership) / 12.0,
                            color: .purple
                        )
                        Divider().background(DS.surfaceBorder)
                        budgetRow(
                            title: viewModel.t(.monthlyDepreciation),
                            icon: "arrow.down.right.circle.fill",
                            iceCost: result.iceDepreciationCost / Double(result.yearsOfOwnership) / 12.0,
                            evCost: result.evDepreciationCost / Double(result.yearsOfOwnership) / 12.0,
                            color: .red
                        )
                    }
                    .background(DS.surface)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(DS.surfaceBorder, lineWidth: 1))
                    .padding(.horizontal)
                    
                }
            }
            .padding(.vertical, 24)
        }
        .background(DS.background.ignoresSafeArea())
    }
    
    private func budgetRow(title: String, icon: String, iceCost: Double, evCost: Double, color: Color) -> some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 40, height: 40)
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.system(size: 16, weight: .semibold))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(DS.textPrimary)
                
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("ICE")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(DS.textTertiary)
                        Text("₺\(Int(iceCost))")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(DS.accentWarm)
                    }
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("EV")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(DS.textTertiary)
                        Text("₺\(Int(evCost))")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(DS.accent)
                    }
                }
            }
            Spacer()
        }
        .padding(16)
    }
}
