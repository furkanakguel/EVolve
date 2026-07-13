import Foundation


struct CarBrand: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let logoDomain: String
    let drivetrain: DrivetrainType?
    let models: [CarModel]
}

struct CarModel: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let yearRange: String
    let imageUrl: String
    let variants: [CarVariant]
}

enum FuelType: String, Codable {
    case gasoline = "Benzin"
    case diesel = "Dizel"
    case hybrid = "Hibrit"
    case electric = "Elektrik"
    case lpg = "LPG"
    
    var icon: String {
        switch self {
        case .gasoline, .diesel, .hybrid, .lpg: return "fuelpump.fill"
        case .electric: return "bolt.car.fill"
        }
    }
}

enum Transmission: String, Codable {
    case manual = "Manuel"
    case automatic = "Otomatik"
}

enum DrivetrainType: String, Codable {
    case ice = "İçten Yanmalı (ICE)"
    case ev = "Elektrikli (EV)"
}

struct CarVariant: Identifiable, Hashable, Codable {
    let id: String
    let engineLabel: String
    let fullLabel: String
    let horsepower: Int
    let fuelType: FuelType
    let transmission: Transmission
    let doors: Int
    
    // burası patlarsa benden günah gitti
    let basePrice: Double // Tahmini Türkiye fiyatı (TL)
    let annualTax: Double // Yıllık MTV (TL)
    
    let factoryConsumption: Double // L/100km or kWh/100km
    let consumptionLabel: String // "5.5 L/100km", "15 kWh/100km"
    let zeroToHundred: Double
    let defaultEnergyPrice: Double // 44.50 (Benzin) or 7.77 (Ev Elektrik)
    let avgAnnualMaintenance: Double
    
    init(id: String = UUID().uuidString, engineLabel: String, fuelType: FuelType, transmission: Transmission, doors: Int, horsepower: Int, factoryConsumption: Double, defaultEnergyPrice: Double, avgAnnualMaintenance: Double, zeroToHundred: Double, basePrice: Double? = nil, annualTax: Double? = nil) {
        self.id = id
        self.engineLabel = engineLabel
        self.fullLabel = "\(engineLabel) \(horsepower) HP"
        self.horsepower = horsepower
        self.fuelType = fuelType
        self.transmission = transmission
        self.doors = doors
        
        self.factoryConsumption = factoryConsumption
        self.consumptionLabel = fuelType == .electric ? "\(factoryConsumption) kWh" : "\(factoryConsumption) L"
        self.zeroToHundred = zeroToHundred
        self.defaultEnergyPrice = defaultEnergyPrice
        self.avgAnnualMaintenance = avgAnnualMaintenance
        
        // uykusuzluktan ne yazdığımı bilmiyorum
        self.basePrice = basePrice ?? Double(horsepower) * 12_000.0
        self.annualTax = annualTax ?? (fuelType == .electric ? 1500.0 : 4500.0)
    }
}
