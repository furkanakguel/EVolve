import SwiftUI

// TODO: buraya sonra dönerim

struct ParameterEditSheet: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                DS.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        parameterSection(
                            title: viewModel.t(.ownershipAndUsage),
                            icon: "calendar",
                            color: DS.accent
                        ) {
                            paramRow(title: viewModel.t(.carOwnership), value: $viewModel.parameters.yearsOfOwnership, unit: viewModel.t(.yearsUnit))
                            paramRow(title: viewModel.t(.annualDriving), value: $viewModel.parameters.annualDrivingDistance, unit: viewModel.t(.kmPerYear))
                        }
                        
                        parameterSection(
                            title: viewModel.t(.iceVehicle),
                            icon: "fuelpump.fill",
                            color: DS.textSecondary
                        ) {
                            paramRow(title: viewModel.t(.carValue), value: $viewModel.parameters.iceBasePrice, unit: "₺")
                            paramRow(title: viewModel.t(.annualDepreciation), value: $viewModel.parameters.iceDepreciationRate, unit: "%")
                            paramRow(title: viewModel.t(.fuelConsumption), value: $viewModel.parameters.iceConsumption, unit: viewModel.t(.lPer100km))
                            paramRow(title: viewModel.t(.fuelPrice), value: $viewModel.parameters.iceFuelPrice, unit: viewModel.t(.tlPerLiter))
                            paramRow(title: viewModel.t(.annualMaintenance), value: $viewModel.parameters.iceAnnualMaintenance, unit: viewModel.t(.tlPerYear))
                            paramRow(title: viewModel.t(.annualTax), value: $viewModel.parameters.iceAnnualTax, unit: "₺")
                            paramRow(title: viewModel.t(.insuranceAndCasco), value: $viewModel.parameters.iceAnnualInsurance, unit: "₺")
                        }
                        
                        parameterSection(
                            title: viewModel.t(.evVehicle),
                            icon: "bolt.fill",
                            color: DS.accent
                        ) {
                            paramRow(title: viewModel.t(.carValue), value: $viewModel.parameters.evBasePrice, unit: "₺")
                            paramRow(title: viewModel.t(.annualDepreciation), value: $viewModel.parameters.evDepreciationRate, unit: "%")
                            paramRow(title: viewModel.t(.energyConsumption), value: $viewModel.parameters.evConsumption, unit: viewModel.t(.kwhPer100km))
                            paramRow(title: viewModel.t(.evHomeEnergyPrice), value: $viewModel.parameters.evHomeEnergyPrice, unit: viewModel.t(.tlPerKwh))
                            paramRow(title: viewModel.t(.evPublicEnergyPrice), value: $viewModel.parameters.evPublicEnergyPrice, unit: viewModel.t(.tlPerKwh))
                            paramRow(title: viewModel.t(.evHomeChargingRatio), value: $viewModel.parameters.evHomeChargingRatio, unit: "%")
                            paramRow(title: viewModel.t(.annualMaintenance), value: $viewModel.parameters.evAnnualMaintenance, unit: viewModel.t(.tlPerYear))
                            paramRow(title: viewModel.t(.annualTax), value: $viewModel.parameters.evAnnualTax, unit: "₺")
                            paramRow(title: viewModel.t(.insuranceAndCasco), value: $viewModel.parameters.evAnnualInsurance, unit: "₺")
                            paramRow(title: viewModel.t(.homeChargerInstallCost), value: $viewModel.parameters.evHomeChargerInstallCost, unit: "₺")
                        }
                        
                        // bi ara burayı refactor etmek lazım
                        parameterSection(
                            title: viewModel.t(.timeFactors),
                            icon: "clock.fill",
                            color: DS.accentWarm
                        ) {
                            paramRow(title: viewModel.t(.minutesPerStop), value: $viewModel.parameters.minutesPerGasStop, unit: viewModel.t(.minutes))
                            paramRow(title: viewModel.t(.tankRange), value: $viewModel.parameters.iceTankRange, unit: viewModel.t(.km))
                            paramRow(title: viewModel.t(.evFastChargingMinutes), value: $viewModel.parameters.evFastChargingMinutes, unit: viewModel.t(.minutes))
                            paramRow(title: viewModel.t(.iceMaintenanceHrs), value: $viewModel.parameters.iceMaintenanceHoursPerYear, unit: viewModel.t(.hrs))
                            paramRow(title: viewModel.t(.evMaintenanceHrs), value: $viewModel.parameters.evMaintenanceHoursPerYear, unit: viewModel.t(.hrs))
                        }
                        
                        Button {
                            withAnimation {
                                if let ice = viewModel.selectedICEVariant, let ev = viewModel.selectedEVVariant {
                                    viewModel.parameters = UserParameters.defaults(ice: ice, ev: ev)
                                }
                            }
                        } label: {
                            Text(viewModel.t(.paramsReset))
                        }
                        .buttonStyle(SubtleButtonStyle())
                        .padding(.top, 8)
                        
                        Spacer(minLength: 40)
                    }
                    .padding(24)
                }
            }
            .navigationTitle(viewModel.t(.paramsTitle))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(viewModel.t(.paramsDone)) {
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.accent)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
    
    
    private func parameterSection<Content: View>(
        title: String,
        icon: String,
        color: Color,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundStyle(color)
                Text(title)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textPrimary)
            }
            
            VStack(spacing: 0) {
                content()
            }
            .card()
        }
    }
    
    private func paramRow(title: String, value: Binding<Double>, unit: String) -> some View {
        VStack(spacing: 0) {
            HStack {
                Text(title)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
                
                Spacer()
                
                HStack(spacing: 4) {
                    TextField("", value: value, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundStyle(DS.textPrimary)
                        .frame(width: 85)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 8)
                        .background(DS.surfaceRaised)
                        .clipShape(RoundedRectangle(cornerRadius: DS.radiusS))
                    
                    Text(unit)
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.textTertiary)
                        .frame(width: 50, alignment: .leading)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            
            Divider()
                .background(DS.surfaceBorder)
                .padding(.leading, 16)
        }
    }
}
