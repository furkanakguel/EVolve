import SwiftUI

struct DecisionCenterView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 24) {
                
                scoreRingView
                    .padding(.top, 16)
                
                summaryTextView
                    .padding(.horizontal, 24)
                
                prosConsView
                    .padding(.horizontal, 24)
                
                simulatorView
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
            }
        }
        .onChange(of: viewModel.parameters) { _ in
            withAnimation {
                viewModel.calculateResults()
            }
        }
    }
    
    
    private var scoreRingView: some View {
        let score = viewModel.suitabilityScore
        let evFavorable = score >= 50
        
        return VStack(spacing: 16) {
            ZStack {
                Circle()
                    .stroke(DS.surfaceBorder.opacity(0.3), lineWidth: 20)
                    .frame(width: 180, height: 180)
                
                Circle()
                    .trim(from: 0, to: score / 100.0)
                    .stroke(evFavorable ? DS.accent : DS.accentWarm, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                    .frame(width: 180, height: 180)
                    .rotationEffect(.degrees(-90))
                    .shadow(color: (evFavorable ? DS.accent : DS.accentWarm).opacity(0.4), radius: 10)
                
                VStack(spacing: 4) {
                    Text("\(Int(score))%")
                        .font(.system(size: 42, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.textPrimary)
                    
                    Text(viewModel.t(.suitabilityScore))
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(DS.textSecondary)
                        .multilineTextAlignment(.center)
                }
            }
            
            Text(evFavorable ? viewModel.t(.evIsFavorable) : viewModel.t(.iceIsFavorable))
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundStyle(evFavorable ? DS.accent : DS.accentWarm)
        }
    }
    
    
    private var summaryTextView: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let be = viewModel.breakEvenYears, be > 0 {
                Text(viewModel.t(.breakEvenSummary).replacingOccurrences(of: "{years}", with: String(format: "%.1f", be)))
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(DS.textPrimary)
                    .lineSpacing(4)
            } else {
                Text(viewModel.t(.immediateSavingsSummary))
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(DS.textPrimary)
                    .lineSpacing(4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(DS.surface)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(DS.surfaceBorder, lineWidth: 1)
        )
    }
    
    
    private var prosConsView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.t(.decisionInsights))
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundColor(DS.textSecondary)
                .padding(.horizontal, 8)
            
            ForEach(viewModel.decisionInsights) { insight in
                HStack(spacing: 12) {
                    Image(systemName: insight.isPositive ? "checkmark.circle.fill" : "exclamationmark.triangle.fill")
                        .foregroundColor(insight.isPositive ? DS.accent : DS.accentWarm)
                        .font(.system(size: 20))
                    
                    Text(insight.text)
                        .font(.system(size: 15, weight: .medium, design: .rounded))
                        .foregroundColor(DS.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(DS.surfaceRaised)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }
    
    
    private var simulatorView: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Image(systemName: "slider.horizontal.3")
                    .foregroundColor(DS.textTertiary)
                Text(viewModel.t(.whatIfSimulator))
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(DS.textSecondary)
            }
            .padding(.horizontal, 8)
            
            VStack(spacing: 16) {
                simulatorSlider(
                    title: viewModel.t(.annualKmTitle),
                    value: $viewModel.parameters.annualDrivingDistance,
                    range: 5000...50000,
                    step: 1000,
                    format: { "\(Int($0)) km" }
                )
                
                simulatorSlider(
                    title: viewModel.t(.yearsOfOwnershipTitle),
                    value: $viewModel.parameters.yearsOfOwnership,
                    range: 1...10,
                    step: 1,
                    format: { "\(Int($0)) " + viewModel.t(.yearsUnit) }
                )
                
                simulatorSlider(
                    title: viewModel.t(.homeChargeRatioTitle),
                    value: $viewModel.parameters.evHomeChargingRatio,
                    range: 0...100,
                    step: 5,
                    format: { "\(Int($0))%" }
                )
                
                simulatorSlider(
                    title: viewModel.t(.gasPriceTitle),
                    value: $viewModel.parameters.iceFuelPrice,
                    range: 20...70,
                    step: 0.5,
                    format: { "₺\(String(format: "%.2f", $0))" }
                )
            }
            .padding(20)
            .background(DS.surface)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(DS.surfaceBorder, lineWidth: 1)
            )
        }
    }
    
    private func simulatorSlider(title: String, value: Binding<Double>, range: ClosedRange<Double>, step: Double, format: (Double) -> String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(DS.textSecondary)
                Spacer()
                Text(format(value.wrappedValue))
                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                    .foregroundColor(DS.textPrimary)
            }
            
            Slider(value: value, in: range, step: step)
                .accentColor(DS.accent)
        }
    }
}
