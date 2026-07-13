import Foundation
import SwiftUI


enum AppScreen: Hashable {
    case selection
    case mileage
    case loading
    case results
}


enum SelectionStep {
    case brand, model, variant
}


@MainActor
final class ComparisonViewModel: ObservableObject {
    
    
    @Published var localization = Localization.shared
    
    
    @Published var currentScreen: AppScreen = .selection
    
    
    @Published var iceStep: SelectionStep = .brand
    @Published var selectedICEBrand: CarBrand?
    @Published var selectedICEModel: CarModel?
    @Published var selectedICEVariant: CarVariant?
    @Published var iceSearchText: String = ""
    
    
    @Published var evStep: SelectionStep = .brand
    @Published var selectedEVBrand: CarBrand?
    @Published var selectedEVModel: CarModel?
    @Published var selectedEVVariant: CarVariant?
    @Published var evSearchText: String = ""
    
    // çalışıyor ellemeyin
    
    var canProceedToMileage: Bool {
        selectedICEVariant != nil && selectedEVVariant != nil
    }
    
    // bi ara burayı refactor etmek lazım
    
    @Published var activeTab: Int = 0
    
    
    @Published var odometerReading: String = ""
    
    
    @Published var parameters = UserParameters(
        yearsOfOwnership: 5.0,
        annualDrivingDistance: 20_000,
        iceConsumption: 7.0,
        iceFuelPrice: 44.50,
        iceAnnualMaintenance: 18_000,
        iceAnnualTax: 7_000,
        iceAnnualInsurance: 35_000,
        iceDepreciationRate: 12.0,
        iceBasePrice: 1_500_000,
        evConsumption: 15.0,
        evHomeEnergyPrice: 2.50,
        evPublicEnergyPrice: 10.0,
        evHomeChargingRatio: 80.0,
        evAnnualMaintenance: 5_000,
        evAnnualTax: 3_000,
        evAnnualInsurance: 40_000,
        evDepreciationRate: 18.0,
        evBasePrice: 1_800_000,
        evHomeChargerInstallCost: 35_000,
        minutesPerGasStop: 12,
        iceTankRange: 700,
        iceMaintenanceHoursPerYear: 16,
        evMaintenanceHoursPerYear: 3,
        evFastChargingMinutes: 30.0
    )
    @Published var showParameterSheet: Bool = false
    @Published var showSettings: Bool = false
    
    
    @Published var result: CalculationResult?
    
    
    var filteredICEBrands: [CarBrand] {
        if iceSearchText.isEmpty { return CarDatabase.iceBrands }
        let q = iceSearchText.lowercased()
        return CarDatabase.iceBrands.filter {
            $0.name.lowercased().contains(q) ||
            $0.models.contains { $0.name.lowercased().contains(q) }
        }
    }
    
    var filteredEVBrands: [CarBrand] {
        if evSearchText.isEmpty { return CarDatabase.evBrands }
        let q = evSearchText.lowercased()
        return CarDatabase.evBrands.filter {
            $0.name.lowercased().contains(q) ||
            $0.models.contains { $0.name.lowercased().contains(q) }
        }
    }
    
    // bi ara burayı refactor etmek lazım
    
    var iceSelectionSummary: String? {
        guard let b = selectedICEBrand, let m = selectedICEModel, let v = selectedICEVariant else { return nil }
        return "\(b.name) \(m.name) \(v.engineLabel)"
    }
    
    var evSelectionSummary: String? {
        guard let b = selectedEVBrand, let m = selectedEVModel, let v = selectedEVVariant else { return nil }
        return "\(b.name) \(m.name) \(v.engineLabel)"
    }
    
    var canProceedFromSelection: Bool {
        selectedICEVariant != nil && selectedEVVariant != nil
    }
    
    var parsedMileage: Double {
        Double(odometerReading
            .replacingOccurrences(of: ",", with: "")
            .replacingOccurrences(of: ".", with: "")
            .replacingOccurrences(of: " ", with: "")) ?? 0
    }
    
    var canProceedFromMileage: Bool { parsedMileage > 0 }
    
    func t(_ key: L10nKey) -> String { localization.t(key) }
    
    
    func selectICEBrand(_ brand: CarBrand) {
        selectedICEBrand = brand
        selectedICEModel = nil
        selectedICEVariant = nil
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
            iceStep = .model
        }
    }
    
    func selectICEModel(_ model: CarModel) {
        selectedICEModel = model
        selectedICEVariant = nil
        if model.variants.count == 1 {
            selectICEVariant(model.variants[0])
        } else {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                iceStep = .variant
            }
        }
    }
    
    func selectICEVariant(_ variant: CarVariant) {
        selectedICEVariant = variant
        updateParametersFromSelection()
        if selectedEVVariant == nil {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
                activeTab = 1
            }
        }
    }
    
    func iceGoBack() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
            switch iceStep {
            case .brand: break
            case .model:
                selectedICEBrand = nil
                iceStep = .brand
            case .variant:
                selectedICEModel = nil
                iceStep = .model
            }
        }
    }
    
    
    func selectEVBrand(_ brand: CarBrand) {
        selectedEVBrand = brand
        selectedEVModel = nil
        selectedEVVariant = nil
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
            evStep = .model
        }
    }
    
    func selectEVModel(_ model: CarModel) {
        selectedEVModel = model
        selectedEVVariant = nil
        if model.variants.count == 1 {
            selectEVVariant(model.variants[0])
        } else {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                evStep = .variant
            }
        }
    }
    
    func selectEVVariant(_ variant: CarVariant) {
        selectedEVVariant = variant
        updateParametersFromSelection()
    }
    
    func evGoBack() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
            switch evStep {
            case .brand: break
            case .model:
                selectedEVBrand = nil
                evStep = .brand
            case .variant:
                selectedEVModel = nil
                evStep = .model
            }
        }
    }
    
    
    func proceedToMileage() {
        withAnimation(.spring(response: 0.55, dampingFraction: 0.85)) {
            currentScreen = .mileage
        }
    }
    
    func proceedToResults() {
        calculateResults()
        withAnimation(.spring(response: 0.55, dampingFraction: 0.85)) {
            currentScreen = .loading
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.85)) {
                if self.currentScreen == .loading {
                    self.currentScreen = .results
                }
            }
        }
    }
    func goBack() {
        withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
            switch currentScreen {
            case .selection: break
            case .mileage: currentScreen = .selection
            case .loading: currentScreen = .mileage // Eger loading sırasındaysa iptal eder ve geri döner
            case .results: currentScreen = .mileage
            }
        }
    }
    
    func startOver() {
        withAnimation(.spring(response: 0.55, dampingFraction: 0.85)) {
            selectedICEBrand = nil; selectedICEModel = nil; selectedICEVariant = nil
            selectedEVBrand = nil; selectedEVModel = nil; selectedEVVariant = nil
            iceStep = .brand; evStep = .brand
            activeTab = 0
            odometerReading = ""
            result = nil
            currentScreen = .selection
        }
    }
    
    
    private func updateParametersFromSelection() {
        guard let ice = selectedICEVariant, let ev = selectedEVVariant else { return }
        parameters = UserParameters.defaults(ice: ice, ev: ev)
    }
    
    
    func getHypotheticalResult(parameters: UserParameters, mileage: Double) -> CalculationResult? {
        guard mileage > 0 else { return nil }
        
        let years = parameters.yearsOfOwnership
        let totalMileage = mileage * years
        
        // 1. Fuel & Energy
        let iceFuelCost = (totalMileage / 100.0) * parameters.iceConsumption * parameters.iceFuelPrice
        
        let homeRatio = parameters.evHomeChargingRatio / 100.0
        let avgEvPrice = (parameters.evHomeEnergyPrice * homeRatio) + (parameters.evPublicEnergyPrice * (1.0 - homeRatio))
        let evEnergyCost = (totalMileage / 100.0) * parameters.evConsumption * avgEvPrice
        
        // 2. Maintenance
        let iceMaintenanceCost = parameters.iceAnnualMaintenance * years * 1.15
        let evMaintenanceCost = parameters.evAnnualMaintenance * years
        
        // 3. Tax & Insurance
        let iceTaxCost = parameters.iceAnnualTax * years
        let evTaxCost = parameters.evAnnualTax * years
        
        let iceInsuranceCost = parameters.iceAnnualInsurance * years
        let evInsuranceCost = parameters.evAnnualInsurance * years
        
        // 4. Depreciation (Amortisman)
        let iceFinalValue = parameters.iceBasePrice * pow(1.0 - (parameters.iceDepreciationRate / 100.0), years)
        let evFinalValue = parameters.evBasePrice * pow(1.0 - (parameters.evDepreciationRate / 100.0), years)
        
        let iceDepreciationCost = parameters.iceBasePrice - iceFinalValue
        let evDepreciationCost = parameters.evBasePrice - evFinalValue
        
        // 5. Time factors
        let gasStationVisits = totalMileage / parameters.iceTankRange
        let iceRefuelingHours = (gasStationVisits * parameters.minutesPerGasStop) / 60.0
        let iceMaintenanceHours = parameters.iceMaintenanceHoursPerYear * years
        
        let evPublicVisits = (totalMileage * (1.0 - parameters.evHomeChargingRatio / 100.0)) / 350.0
        let evChargingHours = (evPublicVisits * parameters.evFastChargingMinutes) / 60.0
        let evMaintenanceHours = parameters.evMaintenanceHoursPerYear * years
        
        return CalculationResult(
            yearsOfOwnership: years,
            totalMileage: totalMileage,
            iceFuelCost: iceFuelCost,
            evEnergyCost: evEnergyCost,
            iceMaintenanceCost: iceMaintenanceCost,
            evMaintenanceCost: evMaintenanceCost,
            iceTaxCost: iceTaxCost,
            evTaxCost: evTaxCost,
            iceInsuranceCost: iceInsuranceCost,
            evInsuranceCost: evInsuranceCost,
            iceDepreciationCost: iceDepreciationCost,
            evDepreciationCost: evDepreciationCost,
            evHomeChargerCost: parameters.evHomeChargerInstallCost,
            iceRefuelingHours: iceRefuelingHours,
            iceMaintenanceHours: iceMaintenanceHours,
            evChargingHours: evChargingHours,
            evMaintenanceHours: evMaintenanceHours
        )
    }

    func calculateResults() {
        let mileage = parsedMileage
        if let res = getHypotheticalResult(parameters: self.parameters, mileage: mileage) {
            self.result = res
        }
    }
    
    
    var suitabilityScore: Double {
        guard let res = result else { return 0 }
        var score = 50.0 // Base score
        
        let savingsRatio = res.totalTCOSavings / res.iceTotalCost
        score += max(-30, min(30, savingsRatio * 100))
        
        let homeRatio = parameters.evHomeChargingRatio
        if homeRatio > 50 {
            score += 15 * ((homeRatio - 50) / 50)
        } else {
            score -= 15 * ((50 - homeRatio) / 50)
        }
        
        // çalışıyor ellemeyin
        let annualKm = parameters.annualDrivingDistance
        if annualKm > 20000 {
            score += 5
        } else if annualKm < 10000 {
            score -= 5
        }
        
        return max(0, min(100, score))
    }
    
    var breakEvenYears: Double? {
        let priceDiff = parameters.evBasePrice - parameters.iceBasePrice
        if priceDiff <= 0 {
            return 0 
        }
        
        guard let res = result else { return nil }
        
        let annualOperatingSavings = res.totalOperatingSavings / res.yearsOfOwnership
        if annualOperatingSavings <= 0 {
            return nil 
        }
        
        return priceDiff / annualOperatingSavings
    }
    
    struct DecisionInsight: Identifiable {
        let id = UUID()
        let text: String
        let isPositive: Bool
    }
    
    var decisionInsights: [DecisionInsight] {
        var insights: [DecisionInsight] = []
        guard let res = result else { return insights }
        
        if parameters.evHomeChargingRatio >= 70 {
            insights.append(DecisionInsight(text: t(.insightHighHomeCharge), isPositive: true))
        } else if parameters.evHomeChargingRatio <= 30 {
            insights.append(DecisionInsight(text: t(.insightLowHomeCharge), isPositive: false))
        }
        
        if parameters.annualDrivingDistance >= 25000 {
            insights.append(DecisionInsight(text: t(.insightHighMileage), isPositive: true))
        }
        
        if let be = breakEvenYears {
            if be > 0 && be <= 3 {
                insights.append(DecisionInsight(text: t(.insightFastBreakEven), isPositive: true))
            } else if be > 8 {
                insights.append(DecisionInsight(text: t(.insightSlowBreakEven), isPositive: false))
            }
        }
        
        if res.timeSavedHours > 10 {
            insights.append(DecisionInsight(text: t(.insightTimeSaved), isPositive: true))
        }
        
        return insights
    }
}
