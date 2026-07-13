import Foundation

// valla çalışıyor ama nasıl ben de bilmiyorum

struct CalculationResult {
    
    
    let yearsOfOwnership: Double
    let totalMileage: Double
    
    let iceFuelCost: Double
    let evEnergyCost: Double
    
    let iceMaintenanceCost: Double
    let evMaintenanceCost: Double
    
    let iceTaxCost: Double
    let evTaxCost: Double
    
    let iceInsuranceCost: Double
    let evInsuranceCost: Double
    
    let iceDepreciationCost: Double
    let evDepreciationCost: Double
    
    let evHomeChargerCost: Double
    
    var iceTotalCost: Double { 
        iceFuelCost + iceMaintenanceCost + iceTaxCost + iceInsuranceCost + iceDepreciationCost
    }
    
    var evTotalCost: Double { 
        evEnergyCost + evMaintenanceCost + evTaxCost + evInsuranceCost + evDepreciationCost + evHomeChargerCost
    }
    
    var iceOperatingCost: Double {
        iceFuelCost + iceMaintenanceCost + iceTaxCost + iceInsuranceCost
    }
    
    var evOperatingCost: Double {
        evEnergyCost + evMaintenanceCost + evTaxCost + evInsuranceCost + evHomeChargerCost
    }
    
    var totalTCOSavings: Double { iceTotalCost - evTotalCost }
    var totalOperatingSavings: Double { iceOperatingCost - evOperatingCost }
    
    // çalışıyor ellemeyin
    var totalSavings: Double { totalTCOSavings }
    
    var savingsPercentage: Double {
        guard iceTotalCost > 0 else { return 0 }
        return (totalSavings / iceTotalCost) * 100.0
    }
    
    
    let iceRefuelingHours: Double
    let iceMaintenanceHours: Double
    let evChargingHours: Double
    let evMaintenanceHours: Double
    
    var iceTotalHours: Double { iceRefuelingHours + iceMaintenanceHours }
    var evTotalHours: Double { evChargingHours + evMaintenanceHours }
    var timeSavedHours: Double { iceTotalHours - evTotalHours }
    var timeSavedDays: Double { timeSavedHours / 24.0 }
    
    
    var icePerKmCost: Double { totalMileage > 0 ? iceTotalCost / totalMileage : 0 }
    var evPerKmCost: Double { totalMileage > 0 ? evTotalCost / totalMileage : 0 }
}


struct UserParameters: Equatable, Codable {
    var yearsOfOwnership: Double
    var annualDrivingDistance: Double
    
    var iceConsumption: Double
    var iceFuelPrice: Double
    var iceAnnualMaintenance: Double
    var iceAnnualTax: Double
    var iceAnnualInsurance: Double
    var iceDepreciationRate: Double // Yıllık değer kaybı oranı %
    var iceBasePrice: Double
    
    var evConsumption: Double
    var evHomeEnergyPrice: Double
    var evPublicEnergyPrice: Double
    var evHomeChargingRatio: Double // % olarak evde şarj oranı
    var evAnnualMaintenance: Double
    var evAnnualTax: Double
    var evAnnualInsurance: Double
    var evDepreciationRate: Double // Yıllık değer kaybı oranı %
    var evBasePrice: Double
    
    var evHomeChargerInstallCost: Double // Tek seferlik
    
    var minutesPerGasStop: Double
    var iceTankRange: Double
    var iceMaintenanceHoursPerYear: Double
    var evMaintenanceHoursPerYear: Double
    var evFastChargingMinutes: Double // Hızlı şarj dolum süresi
}

extension UserParameters {
    static func defaults(ice: CarVariant, ev: CarVariant) -> UserParameters {
        let estimatedTankRange = (50.0 / ice.factoryConsumption) * 100.0
        
        let iceInsurance = ice.basePrice * 0.025
        let evInsurance = ev.basePrice * 0.025
        
        return UserParameters(
            yearsOfOwnership: 5.0,
            annualDrivingDistance: 20_000,
            
            iceConsumption: ice.factoryConsumption,
            iceFuelPrice: ice.defaultEnergyPrice,
            iceAnnualMaintenance: ice.avgAnnualMaintenance,
            iceAnnualTax: ice.annualTax,
            iceAnnualInsurance: iceInsurance,
            iceDepreciationRate: 5.0, // ICE için yıllık %5 değer kaybı
            iceBasePrice: ice.basePrice,
            
            evConsumption: ev.factoryConsumption,
            evHomeEnergyPrice: 2.50, // Varsayılan ev elektriği (₺/kWh)
            evPublicEnergyPrice: 10.0, // Varsayılan hızlı şarj (₺/kWh)
            evHomeChargingRatio: 80.0, // %80 evde şarj
            evAnnualMaintenance: ev.avgAnnualMaintenance,
            evAnnualTax: ev.annualTax,
            evAnnualInsurance: evInsurance,
            evDepreciationRate: 8.0, // EV için yıllık %8 değer kaybı
            evBasePrice: ev.basePrice,
            
            evHomeChargerInstallCost: 35_000, // Ortalama AC şarj istasyonu + kurulum
            
            minutesPerGasStop: 12,
            iceTankRange: estimatedTankRange,
            iceMaintenanceHoursPerYear: 16,
            evMaintenanceHoursPerYear: 3,
            evFastChargingMinutes: 30.0
        )
    }
}
