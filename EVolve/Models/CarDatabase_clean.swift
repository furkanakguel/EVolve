import Foundation


/// Comprehensive vehicle database with realistic Turkish-market data.
/// Organized: Brand → Model → Variant (engine, transmission, doors)
enum CarDatabase {
    
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    
    static let iceBrands: [CarBrand] = [
        toyota, honda, volkswagen, bmw, mercedes, audi,
        fiat, renault, peugeot, citroen, opel,
        hyundai, kia, nissan, mazda, ford,
        skoda, seat, volvo, dacia, mitsubishi,
        suzuki, chevrolet, cupra, miniCooper
    ]
    
    // ─── Toyota ──────────────────────────────────────────────────
    static let toyota = CarBrand(id: "toyota", name: "Toyota", country: "🇯🇵", drivetrain: .ice, models: [
        CarModel(id: "corolla", name: "Corolla", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.6 Benzin", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 132, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.6 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 132, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 17_000, zeroToHundred: 11.0),
            CarVariant(engineLabel: "1.8 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 140, factoryConsumption: 4.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.2),
            CarVariant(engineLabel: "2.0 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 196, factoryConsumption: 4.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 15_000, zeroToHundred: 7.5),
        ]),
        CarModel(id: "camry", name: "Camry", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "2.5 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 209, factoryConsumption: 8.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.3),
            CarVariant(engineLabel: "2.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 218, factoryConsumption: 4.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 7.7),
        ]),
        CarModel(id: "yaris", name: "Yaris", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 Benzin", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 72, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 14.2),
            CarVariant(engineLabel: "1.5 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 125, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 9.7),
            CarVariant(engineLabel: "1.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 116, factoryConsumption: 3.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 11_000, zeroToHundred: 9.7),
        ]),
        CarModel(id: "c-hr", name: "C-HR", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.8 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 4.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.9),
            CarVariant(engineLabel: "2.0 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 197, factoryConsumption: 5.1, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 17_000, zeroToHundred: 8.2),
        ]),
        CarModel(id: "rav4", name: "RAV4", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "2.0 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 175, factoryConsumption: 8.1, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 22_000, zeroToHundred: 9.6),
            CarVariant(engineLabel: "2.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 222, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.1),
        ]),
    ])
    
    // ─── Honda ───────────────────────────────────────────────────
    static let honda = CarBrand(id: "honda", name: "Honda", country: "🇯🇵", drivetrain: .ice, models: [
        CarModel(id: "civic", name: "Civic", yearRange: "2017-2025", variants: [
            CarVariant(engineLabel: "1.0 VTEC Turbo", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 126, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 10.8),
            CarVariant(engineLabel: "1.5 VTEC Turbo", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 182, factoryConsumption: 6.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 7.7),
            CarVariant(engineLabel: "2.0 e:HEV", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 184, factoryConsumption: 4.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.8),
        ]),
        CarModel(id: "hr-v", name: "HR-V", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.5 VTEC Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 182, factoryConsumption: 7.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 19_000, zeroToHundred: 8.6),
            CarVariant(engineLabel: "1.5 e:HEV", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 131, factoryConsumption: 5.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.6),
        ]),
        CarModel(id: "jazz", name: "Jazz", yearRange: "2020-2024", variants: [
            CarVariant(engineLabel: "1.5 e:HEV", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 109, factoryConsumption: 4.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 9.4),
        ]),
    ])
    
    // ─── Volkswagen ──────────────────────────────────────────────
    static let volkswagen = CarBrand(id: "vw", name: "Volkswagen", country: "🇩🇪", drivetrain: .ice, models: [
        CarModel(id: "golf", name: "Golf", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 22_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 5.2, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 24_000, zeroToHundred: 8.7),
            CarVariant(engineLabel: "2.0 TSI GTI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 245, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 6.2),
        ]),
        CarModel(id: "passat", name: "Passat", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 24_000, zeroToHundred: 8.8),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 26_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 200, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 28_000, zeroToHundred: 7.1),
        ]),
        CarModel(id: "polo", name: "Polo", yearRange: "2018-2025", variants: [
            CarVariant(engineLabel: "1.0 MPI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 80, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 13.5),
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 95, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.8),
        ]),
        CarModel(id: "t-roc", name: "T-Roc", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 10.6),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 22_000, zeroToHundred: 8.4),
        ]),
        CarModel(id: "tiguan", name: "Tiguan", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 24_000, zeroToHundred: 9.0),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 26_000, zeroToHundred: 8.9),
        ]),
    ])
    
    // ─── BMW ─────────────────────────────────────────────────────
    static let bmw = CarBrand(id: "bmw", name: "BMW", country: "🇩🇪", drivetrain: .ice, models: [
        CarModel(id: "3series", name: "3 Serisi", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "318i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 156, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 32_000, zeroToHundred: 8.4),
            CarVariant(engineLabel: "320i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 184, factoryConsumption: 7.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 35_000, zeroToHundred: 7.1),
            CarVariant(engineLabel: "320d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 190, factoryConsumption: 5.3, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 36_000, zeroToHundred: 6.8),
            CarVariant(engineLabel: "330i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 258, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 40_000, zeroToHundred: 5.8),
        ]),
        CarModel(id: "5series", name: "5 Serisi", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "520i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 184, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 38_000, zeroToHundred: 7.5),
            CarVariant(engineLabel: "520d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 190, factoryConsumption: 5.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 40_000, zeroToHundred: 7.2),
            CarVariant(engineLabel: "530i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 252, factoryConsumption: 8.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 45_000, zeroToHundred: 6.1),
        ]),
        CarModel(id: "1series", name: "1 Serisi", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "116i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 109, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 26_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "118i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 8.5),
        ]),
        CarModel(id: "x1", name: "X1", yearRange: "2022-2025", variants: [
            CarVariant(engineLabel: "sDrive18i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 9.2),
            CarVariant(engineLabel: "sDrive20i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 7.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 32_000, zeroToHundred: 7.9),
        ]),
    ])
    
    // ─── Mercedes ────────────────────────────────────────────────
    static let mercedes = CarBrand(id: "mercedes", name: "Mercedes-Benz", country: "🇩🇪", drivetrain: .ice, models: [
        CarModel(id: "c-class", name: "C-Serisi", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "C180", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 170, factoryConsumption: 7.3, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 36_000, zeroToHundred: 7.9),
            CarVariant(engineLabel: "C200", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 40_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "C220d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 200, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 42_000, zeroToHundred: 7.3),
        ]),
        CarModel(id: "a-class", name: "A-Serisi", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "A180", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 8.8),
            CarVariant(engineLabel: "A200", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 163, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 32_000, zeroToHundred: 8.0),
            CarVariant(engineLabel: "A200d", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 4.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 34_000, zeroToHundred: 8.1),
        ]),
        CarModel(id: "e-class", name: "E-Serisi", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "E200", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 45_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "E220d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 200, factoryConsumption: 5.6, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 48_000, zeroToHundred: 7.3),
        ]),
        CarModel(id: "cla", name: "CLA", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "CLA 180", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 136, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 9.0),
            CarVariant(engineLabel: "CLA 200", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 163, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 34_000, zeroToHundred: 8.0),
        ]),
    ])
    
    // ─── Audi ────────────────────────────────────────────────────
    static let audi = CarBrand(id: "audi", name: "Audi", country: "🇩🇪", drivetrain: .ice, models: [
        CarModel(id: "a3", name: "A3", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "30 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 110, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 26_000, zeroToHundred: 10.4),
            CarVariant(engineLabel: "35 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 8.2),
            CarVariant(engineLabel: "35 TDI", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 4.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 30_000, zeroToHundred: 8.4),
        ]),
        CarModel(id: "a4", name: "A4", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "35 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "40 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 34_000, zeroToHundred: 7.1),
            CarVariant(engineLabel: "40 TDI", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 5.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 36_000, zeroToHundred: 6.8),
        ]),
        CarModel(id: "q3", name: "Q3", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "35 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 8.7),
            CarVariant(engineLabel: "35 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 30_000, zeroToHundred: 8.9),
        ]),
    ])
    
    // ─── Fiat ────────────────────────────────────────────────────
    static let fiat = CarBrand(id: "fiat", name: "Fiat", country: "🇮🇹", drivetrain: .ice, models: [
        CarModel(id: "egea", name: "Egea", yearRange: "2016-2025", variants: [
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 95, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.8),
            CarVariant(engineLabel: "1.4 LPG", fuelType: .lpg, transmission: .manual, doors: 4, horsepower: 95, factoryConsumption: 8.0, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 13_000, zeroToHundred: 13.2),
            CarVariant(engineLabel: "1.6 Dizel", fuelType: .diesel, transmission: .manual, doors: 4, horsepower: 120, factoryConsumption: 4.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 14_000, zeroToHundred: 10.5),
            CarVariant(engineLabel: "1.6 Dizel", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 120, factoryConsumption: 5.2, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 15_000, zeroToHundred: 11.2),
        ]),
        CarModel(id: "egea-cross", name: "Egea Cross", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 95, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 13.5),
            CarVariant(engineLabel: "1.6 Dizel", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 16_000, zeroToHundred: 10.0),
        ]),
        CarModel(id: "500", name: "500", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 Hibrit", fuelType: .hybrid, transmission: .manual, doors: 3, horsepower: 70, factoryConsumption: 4.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 13.8),
        ]),
    ])
    
    // ─── Renault ─────────────────────────────────────────────────
    static let renault = CarBrand(id: "renault", name: "Renault", country: "🇫🇷", drivetrain: .ice, models: [
        CarModel(id: "clio", name: "Clio", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.0),
            CarVariant(engineLabel: "1.0 TCe LPG", fuelType: .lpg, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 7.2, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 13_000, zeroToHundred: 11.0),
            CarVariant(engineLabel: "1.6 E-TECH Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 145, factoryConsumption: 4.3, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.3),
        ]),
        CarModel(id: "megane", name: "Megane", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.3 TCe", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.4),
            CarVariant(engineLabel: "1.5 dCi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 115, factoryConsumption: 4.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 18_000, zeroToHundred: 11.3),
        ]),
        CarModel(id: "captur", name: "Captur", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 12.5),
            CarVariant(engineLabel: "1.3 TCe", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.5),
        ]),
    ])
    
    // ─── Peugeot ─────────────────────────────────────────────────
    static let peugeot = CarBrand(id: "peugeot", name: "Peugeot", country: "🇫🇷", drivetrain: .ice, models: [
        CarModel(id: "208", name: "208", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 75, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 13.5),
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 8.7),
        ]),
        CarModel(id: "2008", name: "2008", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.9),
            CarVariant(engineLabel: "1.5 BlueHDi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 4.6, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 18_000, zeroToHundred: 9.0),
        ]),
        CarModel(id: "3008", name: "3008", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 9.6),
            CarVariant(engineLabel: "1.5 BlueHDi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 5.0, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 22_000, zeroToHundred: 9.8),
        ]),
    ])
    
    // ─── Citroën ─────────────────────────────────────────────────
    static let citroen = CarBrand(id: "citroen", name: "Citroën", country: "🇫🇷", drivetrain: .ice, models: [
        CarModel(id: "c3", name: "C3", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 83, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 13.0),
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 110, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.8),
        ]),
        CarModel(id: "c3-aircross", name: "C3 Aircross", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.2),
        ]),
    ])
    
    // ─── Opel ────────────────────────────────────────────────────
    static let opel = CarBrand(id: "opel", name: "Opel", country: "🇩🇪", drivetrain: .ice, models: [
        CarModel(id: "corsa", name: "Corsa", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.2 Benzin", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 75, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 14.0),
            CarVariant(engineLabel: "1.2 Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 8.7),
        ]),
        CarModel(id: "astra", name: "Astra", yearRange: "2022-2025", variants: [
            CarVariant(engineLabel: "1.2 Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.0),
            CarVariant(engineLabel: "1.5 Dizel", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 4.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 18_000, zeroToHundred: 9.2),
        ]),
    ])
    
    // ─── Hyundai ─────────────────────────────────────────────────
    static let hyundai = CarBrand(id: "hyundai", name: "Hyundai", country: "🇰🇷", drivetrain: .ice, models: [
        CarModel(id: "i20", name: "i20", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 5.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 10.4),
            CarVariant(engineLabel: "1.4 MPI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 100, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 12.5),
        ]),
        CarModel(id: "i30", name: "i30", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.5 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 160, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.2),
        ]),
        CarModel(id: "tucson", name: "Tucson", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.6 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.6),
            CarVariant(engineLabel: "1.6 T-GDi Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 230, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.8),
            CarVariant(engineLabel: "1.6 CRDi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 10.4),
        ]),
        CarModel(id: "bayon", name: "Bayon", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 5.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 10.7),
            CarVariant(engineLabel: "1.4 MPI LPG", fuelType: .lpg, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 7.5, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 13_000, zeroToHundred: 12.0),
        ]),
    ])
    
    // ─── Kia ─────────────────────────────────────────────────────
    static let kia = CarBrand(id: "kia", name: "Kia", country: "🇰🇷", drivetrain: .ice, models: [
        CarModel(id: "ceed", name: "Ceed", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 120, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.5 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 160, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.4),
        ]),
        CarModel(id: "sportage", name: "Sportage", yearRange: "2022-2025", variants: [
            CarVariant(engineLabel: "1.6 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.4),
            CarVariant(engineLabel: "1.6 T-GDi Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 230, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.8),
        ]),
        CarModel(id: "stonic", name: "Stonic", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 120, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 10.0),
        ]),
    ])
    
    // ─── Nissan ──────────────────────────────────────────────────
    static let nissan = CarBrand(id: "nissan", name: "Nissan", country: "🇯🇵", drivetrain: .ice, models: [
        CarModel(id: "qashqai", name: "Qashqai", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.3 DIG-T", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 158, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.2),
            CarVariant(engineLabel: "1.5 e-POWER", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 190, factoryConsumption: 5.3, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.9),
        ]),
        CarModel(id: "juke", name: "Juke", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 DIG-T", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 114, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 10.7),
        ]),
    ])
    
    // ─── Mazda ───────────────────────────────────────────────────
    static let mazda = CarBrand(id: "mazda", name: "Mazda", country: "🇯🇵", drivetrain: .ice, models: [
        CarModel(id: "mazda3", name: "Mazda3", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "2.0 Skyactiv-G", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.6),
        ]),
        CarModel(id: "cx-30", name: "CX-30", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "2.0 Skyactiv-G", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.8),
            CarVariant(engineLabel: "1.8 Skyactiv-D", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 116, factoryConsumption: 5.0, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 10.5),
        ]),
    ])
    
    // ─── Ford ────────────────────────────────────────────────────
    static let ford = CarBrand(id: "ford", name: "Ford", country: "🇺🇸", drivetrain: .ice, models: [
        CarModel(id: "focus", name: "Focus", yearRange: "2018-2024", variants: [
            CarVariant(engineLabel: "1.0 EcoBoost", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 125, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.8),
            CarVariant(engineLabel: "1.5 EcoBoost", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 182, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.3),
            CarVariant(engineLabel: "1.5 EcoBlue", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 120, factoryConsumption: 4.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 9.6),
        ]),
        CarModel(id: "puma", name: "Puma", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 EcoBoost", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 125, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.8),
            CarVariant(engineLabel: "1.0 EcoBoost Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 155, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 8.7),
        ]),
        CarModel(id: "kuga", name: "Kuga", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.5 EcoBoost", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 9.5),
            CarVariant(engineLabel: "2.5 FHEV", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 190, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.1),
        ]),
    ])
    
    // ─── Škoda ───────────────────────────────────────────────────
    static let skoda = CarBrand(id: "skoda", name: "Škoda", country: "🇨🇿", drivetrain: .ice, models: [
        CarModel(id: "octavia", name: "Octavia", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.6),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.4),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 4.9, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 8.5),
        ]),
        CarModel(id: "superb", name: "Superb", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.7),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 200, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 24_000, zeroToHundred: 7.0),
        ]),
        CarModel(id: "karoq", name: "Karoq", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.6),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.4),
        ]),
    ])
    
    // ─── SEAT ────────────────────────────────────────────────────
    static let seat = CarBrand(id: "seat", name: "SEAT", country: "🇪🇸", drivetrain: .ice, models: [
        CarModel(id: "leon", name: "Leon", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.2),
        ]),
        CarModel(id: "ibiza", name: "Ibiza", yearRange: "2019-2025", variants: [
            CarVariant(engineLabel: "1.0 MPI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 80, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 14.0),
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 110, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.8),
        ]),
    ])
    
    // ─── Volvo ───────────────────────────────────────────────────
    static let volvo = CarBrand(id: "volvo", name: "Volvo", country: "🇸🇪", drivetrain: .ice, models: [
        CarModel(id: "xc40", name: "XC40", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "T2 1.5", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 129, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 24_000, zeroToHundred: 10.0),
            CarVariant(engineLabel: "B4 2.0", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 197, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 7.4),
        ]),
        CarModel(id: "s60", name: "S60", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "B4 2.0", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 197, factoryConsumption: 7.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "B5 2.0", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 250, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 34_000, zeroToHundred: 6.3),
        ]),
    ])
    
    // ─── Dacia ───────────────────────────────────────────────────
    static let dacia = CarBrand(id: "dacia", name: "Dacia", country: "🇷🇴", drivetrain: .ice, models: [
        CarModel(id: "sandero", name: "Sandero", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.0 SCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 67, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 8_000, zeroToHundred: 15.5),
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 9_000, zeroToHundred: 12.2),
            CarVariant(engineLabel: "1.0 TCe LPG", fuelType: .lpg, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 7.2, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 10_000, zeroToHundred: 11.5),
        ]),
        CarModel(id: "duster", name: "Duster", yearRange: "2022-2025", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 12.8),
            CarVariant(engineLabel: "1.3 TCe", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 9.8),
            CarVariant(engineLabel: "1.5 dCi", fuelType: .diesel, transmission: .manual, doors: 5, horsepower: 115, factoryConsumption: 5.3, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 12_000, zeroToHundred: 11.8),
        ]),
        CarModel(id: "jogger", name: "Jogger", yearRange: "2022-2025", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 11.0),
            CarVariant(engineLabel: "1.6 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 4.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 10.1),
        ]),
    ])
    
    // ─── Mitsubishi ──────────────────────────────────────────────
    static let mitsubishi = CarBrand(id: "mitsubishi", name: "Mitsubishi", country: "🇯🇵", drivetrain: .ice, models: [
        CarModel(id: "asx", name: "ASX", yearRange: "2023-2025", variants: [
            CarVariant(engineLabel: "1.3 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.5),
        ]),
        CarModel(id: "eclipse-cross", name: "Eclipse Cross", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.5 Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 163, factoryConsumption: 7.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.0),
        ]),
    ])
    
    // ─── Suzuki ──────────────────────────────────────────────────
    static let suzuki = CarBrand(id: "suzuki", name: "Suzuki", country: "🇯🇵", drivetrain: .ice, models: [
        CarModel(id: "vitara", name: "Vitara", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.4 Boosterjet", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 129, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.5),
            CarVariant(engineLabel: "1.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 115, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.0),
        ]),
        CarModel(id: "swift", name: "Swift", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.2 Hibrit", fuelType: .hybrid, transmission: .manual, doors: 5, horsepower: 83, factoryConsumption: 4.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 12.0),
        ]),
        CarModel(id: "s-cross", name: "S-Cross", yearRange: "2022-2025", variants: [
            CarVariant(engineLabel: "1.4 Boosterjet Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 129, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.5),
        ]),
    ])
    
    // ─── Chevrolet ───────────────────────────────────────────────
    static let chevrolet = CarBrand(id: "chevrolet", name: "Chevrolet", country: "🇺🇸", drivetrain: .ice, models: [
        CarModel(id: "aveo", name: "Aveo", yearRange: "2018-2023", variants: [
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 100, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.2),
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 100, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 13.0),
        ]),
    ])
    
    // ─── Cupra ───────────────────────────────────────────────────
    static let cupra = CarBrand(id: "cupra", name: "Cupra", country: "🇪🇸", drivetrain: .ice, models: [
        CarModel(id: "formentor", name: "Formentor", yearRange: "2021-2025", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.2),
            CarVariant(engineLabel: "2.0 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 310, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 4.9),
        ]),
        CarModel(id: "leon-cupra", name: "Leon", yearRange: "2020-2025", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.2),
        ]),
    ])
    
    // ─── MINI ───────────────────────
