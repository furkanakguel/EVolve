import SwiftUI

struct ChargingPlannerView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    let parameters: UserParameters
    
    var weeklyDistance: Double {
        parameters.annualDrivingDistance / 52.0
    }
    
    var estimatedBatteryCapacity: Double {
        65.0
    }
    
    var estimatedRange: Double {
        (estimatedBatteryCapacity / parameters.evConsumption) * 100.0
    }
    
    var chargesPerWeek: Double {
        weeklyDistance / estimatedRange
    }
    
    var weeklyHomeCost: Double {
        (weeklyDistance / 100.0) * parameters.evConsumption * parameters.evHomeEnergyPrice
    }
    
    var weeklyPublicCost: Double {
        (weeklyDistance / 100.0) * parameters.evConsumption * parameters.evPublicEnergyPrice
    }
    
    var weeklyIceCost: Double {
        (weeklyDistance / 100.0) * parameters.iceConsumption * parameters.iceFuelPrice
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.t(.chargingPlanTitle))
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text(viewModel.t(.chargingPlanSubtitle))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal)
                
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 20) {
                        HStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(DS.accentBlue.opacity(0.2))
                                    .frame(width: 50, height: 50)
                                Image(systemName: "map.fill")
                                    .foregroundColor(DS.accentBlue)
                                    .font(.system(size: 22, weight: .bold))
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(viewModel.t(.weeklyProfile).uppercased())
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white.opacity(0.6))
                                
                                HStack(alignment: .firstTextBaseline, spacing: 4) {
                                    Text("\(Int(weeklyDistance))")
                                        .font(.system(size: 28, weight: .heavy, design: .rounded))
                                        .foregroundColor(.white)
                                    Text("km / \(viewModel.t(.week))")
                                        .font(.subheadline)
                                        .foregroundColor(.white.opacity(0.8))
                                }
                            }
                            Spacer()
                        }
                        
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "sparkles")
                                .foregroundColor(DS.accentBlue)
                                .font(.system(size: 16))
                                .padding(.top, 2)
                            
                            Text(viewModel.t(.weeklyProfileDesc).replacingOccurrences(of: "%@", with: "\(Int(weeklyDistance))"))
                                .font(.footnote)
                                .foregroundColor(.white.opacity(0.7))
                                .fixedSize(horizontal: false, vertical: true)
                            Spacer()
                        }
                        .padding(16)
                        .background(Color.black.opacity(0.2))
                        .cornerRadius(12)
                    }
                    .padding(24)
                    .background(
                        LinearGradient(colors: [DS.surfaceRaised, DS.accentBlue.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .card()
                    
                    VStack(alignment: .leading, spacing: 20) {
                        HStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(DS.accent.opacity(0.2))
                                    .frame(width: 50, height: 50)
                                Image(systemName: "bolt.car.fill")
                                    .foregroundColor(DS.accent)
                                    .font(.system(size: 22, weight: .bold))
                                    .shadow(color: DS.accent.opacity(0.5), radius: 5)
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(viewModel.t(.chargingFrequency).uppercased())
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white.opacity(0.6))
                                
                                Text(chargesPerWeek < 1 ? viewModel.t(.lessThanOnce) : viewModel.t(.timesAWeek).replacingOccurrences(of: "%@", with: String(format: "%.1f", chargesPerWeek)))
                                    .font(.system(size: 24, weight: .heavy, design: .rounded))
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        
                        Text(viewModel.t(.estimatedRangeText).replacingOccurrences(of: "%@", with: "\(Int(estimatedRange))"))
                            .font(.footnote)
                            .foregroundColor(DS.accent.opacity(0.8))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(DS.accent.opacity(0.1))
                            .cornerRadius(10)
                    }
                    .padding(24)
                    .background(
                        LinearGradient(colors: [DS.surfaceRaised, DS.accent.opacity(0.05)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .card()
                    
                    VStack(alignment: .leading, spacing: 24) {
                        HStack(spacing: 12) {
                            Image(systemName: "chart.bar.xaxis")
                                .foregroundColor(DS.accentWarm)
                                .font(.system(size: 20, weight: .bold))
                            Text(viewModel.t(.weeklyCostComparison))
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 20) {
                            costBarRow(
                                title: viewModel.t(.homeCharging),
                                amount: weeklyHomeCost,
                                maxAmount: weeklyIceCost,
                                color: DS.accent
                            )
                            
                            costBarRow(
                                title: viewModel.t(.publicCharging),
                                amount: weeklyPublicCost,
                                maxAmount: weeklyIceCost,
                                color: Color.orange
                            )
                            
                            costBarRow(
                                title: "\(viewModel.t(.iceCost)) (ICE)",
                                amount: weeklyIceCost,
                                maxAmount: weeklyIceCost,
                                color: DS.accentWarm
                            )
                        }
                    }
                    .padding(24)
                    .card()
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
    
    private func costBarRow(title: String, amount: Double, maxAmount: Double, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.white.opacity(0.8))
                Spacer()
                Text("₺\(Int(amount))")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(color)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(Color.black.opacity(0.3))
                        .frame(height: 12)
                    
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(
                            LinearGradient(colors: [color.opacity(0.6), color], startPoint: .leading, endPoint: .trailing)
                        )
                        .frame(width: maxAmount > 0 ? CGFloat(amount / maxAmount) * geometry.size.width : 0, height: 12)
                        .shadow(color: color.opacity(0.5), radius: 5, x: 0, y: 0)
                }
            }
            .frame(height: 12)
        }
    }
}
