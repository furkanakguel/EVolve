import Foundation

// TODO: buraya sonra dönerim

/// Comprehensive vehicle database with realistic Turkish-market data.
/// Organized: Brand → Model → Variant (engine, transmission, doors)
enum CarDatabase {

    static func photoUrl(for brand: String, model: String) -> String {
        let cleanBrand = brand.lowercased().replacingOccurrences(of: " ", with: "")
        let cleanModel = model.lowercased().replacingOccurrences(of: " ", with: "")
        return "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=\(cleanBrand)&modelFamily=\(cleanModel)&zoomType=fullscreen"
    }

    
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
    static let toyota = CarBrand(id: "toyota", name: "Toyota", logoDomain: "toyota.com", drivetrain: .ice, models: [
        CarModel(id: "corolla", name: "Corolla", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=toyota&modelFamily=corolla&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.6 Benzin", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 132, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.6 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 132, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 17_000, zeroToHundred: 11.0),
            CarVariant(engineLabel: "1.8 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 140, factoryConsumption: 4.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.2),
            CarVariant(engineLabel: "2.0 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 196, factoryConsumption: 4.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 15_000, zeroToHundred: 7.5),
        ]),
        CarModel(id: "camry", name: "Camry", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=toyota&modelFamily=camry&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "2.5 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 209, factoryConsumption: 8.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.3),
            CarVariant(engineLabel: "2.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 218, factoryConsumption: 4.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 7.7),
        ]),
        CarModel(id: "yaris", name: "Yaris", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=toyota&modelFamily=yaris&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 Benzin", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 72, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 14.2),
            CarVariant(engineLabel: "1.5 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 125, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 9.7),
            CarVariant(engineLabel: "1.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 116, factoryConsumption: 3.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 11_000, zeroToHundred: 9.7),
        ]),
        CarModel(id: "c-hr", name: "C-HR", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=toyota&modelFamily=c-hr&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.8 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 4.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.9),
            CarVariant(engineLabel: "2.0 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 197, factoryConsumption: 5.1, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 17_000, zeroToHundred: 8.2),
        ]),
        CarModel(id: "rav4", name: "RAV4", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=toyota&modelFamily=rav4&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "2.0 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 175, factoryConsumption: 8.1, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 22_000, zeroToHundred: 9.6),
            CarVariant(engineLabel: "2.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 222, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.1),
        ]),
    ])
    
    // ─── Honda ───────────────────────────────────────────────────
    static let honda = CarBrand(id: "honda", name: "Honda", logoDomain: "honda.com", drivetrain: .ice, models: [
        CarModel(id: "civic", name: "Civic", yearRange: "2017-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=honda&modelFamily=civic&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 VTEC Turbo", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 126, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 10.8),
            CarVariant(engineLabel: "1.5 VTEC Turbo", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 182, factoryConsumption: 6.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 7.7),
            CarVariant(engineLabel: "2.0 e:HEV", fuelType: .hybrid, transmission: .automatic, doors: 4, horsepower: 184, factoryConsumption: 4.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.8),
        ]),
        CarModel(id: "hr-v", name: "HR-V", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=honda&modelFamily=hr-v&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 VTEC Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 182, factoryConsumption: 7.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 19_000, zeroToHundred: 8.6),
            CarVariant(engineLabel: "1.5 e:HEV", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 131, factoryConsumption: 5.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.6),
        ]),
        CarModel(id: "jazz", name: "Jazz", yearRange: "2020-2024", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=honda&modelFamily=jazz&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 e:HEV", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 109, factoryConsumption: 4.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 9.4),
        ]),
    ])
    
    // ─── Volkswagen ──────────────────────────────────────────────
    static let volkswagen = CarBrand(id: "vw", name: "Volkswagen", logoDomain: "volkswagen.com", drivetrain: .ice, models: [
        CarModel(id: "golf", name: "Golf", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volkswagen&modelFamily=golf&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 22_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 5.2, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 24_000, zeroToHundred: 8.7),
            CarVariant(engineLabel: "2.0 TSI GTI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 245, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 6.2),
        ]),
        CarModel(id: "passat", name: "Passat", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volkswagen&modelFamily=passat&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 24_000, zeroToHundred: 8.8),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 26_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 200, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 28_000, zeroToHundred: 7.1),
        ]),
        CarModel(id: "polo", name: "Polo", yearRange: "2018-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volkswagen&modelFamily=polo&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 MPI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 80, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 13.5),
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 95, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.8),
        ]),
        CarModel(id: "t-roc", name: "T-Roc", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volkswagen&modelFamily=t-roc&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 10.6),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 22_000, zeroToHundred: 8.4),
        ]),
        CarModel(id: "tiguan", name: "Tiguan", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volkswagen&modelFamily=tiguan&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 24_000, zeroToHundred: 9.0),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 26_000, zeroToHundred: 8.9),
        ]),
    ])
    
    // ─── BMW ─────────────────────────────────────────────────────
    static let bmw = CarBrand(id: "bmw", name: "BMW", logoDomain: "bmw.com", drivetrain: .ice, models: [
        CarModel(id: "3series", name: "3 Serisi", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw&modelFamily=3series&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "318i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 156, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 32_000, zeroToHundred: 8.4),
            CarVariant(engineLabel: "320i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 184, factoryConsumption: 7.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 35_000, zeroToHundred: 7.1),
            CarVariant(engineLabel: "320d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 190, factoryConsumption: 5.3, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 36_000, zeroToHundred: 6.8),
            CarVariant(engineLabel: "330i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 258, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 40_000, zeroToHundred: 5.8),
        ]),
        CarModel(id: "5series", name: "5 Serisi", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw&modelFamily=5series&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "520i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 184, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 38_000, zeroToHundred: 7.5),
            CarVariant(engineLabel: "520d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 190, factoryConsumption: 5.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 40_000, zeroToHundred: 7.2),
            CarVariant(engineLabel: "530i", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 252, factoryConsumption: 8.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 45_000, zeroToHundred: 6.1),
        ]),
        CarModel(id: "1series", name: "1 Serisi", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw&modelFamily=1series&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "116i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 109, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 26_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "118i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 8.5),
        ]),
        CarModel(id: "x1", name: "X1", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw&modelFamily=x1&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "sDrive18i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 9.2),
            CarVariant(engineLabel: "sDrive20i", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 7.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 32_000, zeroToHundred: 7.9),
        ]),
    ])
    
    // ─── Mercedes ────────────────────────────────────────────────
    static let mercedes = CarBrand(id: "mercedes", name: "Mercedes-Benz", logoDomain: "mercedes-benz.com", drivetrain: .ice, models: [
        CarModel(id: "c-class", name: "C-Serisi", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-benz&modelFamily=cclass&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "C180", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 170, factoryConsumption: 7.3, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 36_000, zeroToHundred: 7.9),
            CarVariant(engineLabel: "C200", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 40_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "C220d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 200, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 42_000, zeroToHundred: 7.3),
        ]),
        CarModel(id: "a-class", name: "A-Serisi", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-benz&modelFamily=aclass&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "A180", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 8.8),
            CarVariant(engineLabel: "A200", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 163, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 32_000, zeroToHundred: 8.0),
            CarVariant(engineLabel: "A200d", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 4.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 34_000, zeroToHundred: 8.1),
        ]),
        CarModel(id: "e-class", name: "E-Serisi", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-benz&modelFamily=eclass&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "E200", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 45_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "E220d", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 200, factoryConsumption: 5.6, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 48_000, zeroToHundred: 7.3),
        ]),
        CarModel(id: "cla", name: "CLA", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-benz&modelFamily=cla&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "CLA 180", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 136, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 9.0),
            CarVariant(engineLabel: "CLA 200", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 163, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 34_000, zeroToHundred: 8.0),
        ]),
    ])
    
    // ─── Audi ────────────────────────────────────────────────────
    static let audi = CarBrand(id: "audi", name: "Audi", logoDomain: "audi.com", drivetrain: .ice, models: [
        CarModel(id: "a3", name: "A3", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=audi&modelFamily=a3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "30 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 110, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 26_000, zeroToHundred: 10.4),
            CarVariant(engineLabel: "35 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 8.2),
            CarVariant(engineLabel: "35 TDI", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 4.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 30_000, zeroToHundred: 8.4),
        ]),
        CarModel(id: "a4", name: "A4", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=audi&modelFamily=a4&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "35 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 150, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "40 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 34_000, zeroToHundred: 7.1),
            CarVariant(engineLabel: "40 TDI", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 5.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 36_000, zeroToHundred: 6.8),
        ]),
        CarModel(id: "q3", name: "Q3", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=audi&modelFamily=q3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "35 TFSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 8.7),
            CarVariant(engineLabel: "35 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 30_000, zeroToHundred: 8.9),
        ]),
    ])
    
    // ─── Fiat ────────────────────────────────────────────────────
    static let fiat = CarBrand(id: "fiat", name: "Fiat", logoDomain: "fiat.com", drivetrain: .ice, models: [
        CarModel(id: "egea", name: "Egea", yearRange: "2016-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=fiat&modelFamily=egea&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 95, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.8),
            CarVariant(engineLabel: "1.4 LPG", fuelType: .lpg, transmission: .manual, doors: 4, horsepower: 95, factoryConsumption: 8.0, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 13_000, zeroToHundred: 13.2),
            CarVariant(engineLabel: "1.6 Dizel", fuelType: .diesel, transmission: .manual, doors: 4, horsepower: 120, factoryConsumption: 4.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 14_000, zeroToHundred: 10.5),
            CarVariant(engineLabel: "1.6 Dizel", fuelType: .diesel, transmission: .automatic, doors: 4, horsepower: 120, factoryConsumption: 5.2, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 15_000, zeroToHundred: 11.2),
        ]),
        CarModel(id: "egea-cross", name: "Egea Cross", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=fiat&modelFamily=egeacross&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 95, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 13.5),
            CarVariant(engineLabel: "1.6 Dizel", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 16_000, zeroToHundred: 10.0),
        ]),
        CarModel(id: "500", name: "500", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=fiat&modelFamily=500&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 Hibrit", fuelType: .hybrid, transmission: .manual, doors: 3, horsepower: 70, factoryConsumption: 4.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 13.8),
        ]),
    ])
    
    // ─── Renault ─────────────────────────────────────────────────
    static let renault = CarBrand(id: "renault", name: "Renault", logoDomain: "renault.com", drivetrain: .ice, models: [
        CarModel(id: "clio", name: "Clio", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=renault&modelFamily=clio&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.0),
            CarVariant(engineLabel: "1.0 TCe LPG", fuelType: .lpg, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 7.2, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 13_000, zeroToHundred: 11.0),
            CarVariant(engineLabel: "1.6 E-TECH Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 145, factoryConsumption: 4.3, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.3),
        ]),
        CarModel(id: "megane", name: "Megane", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=renault&modelFamily=megane&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.3 TCe", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.4),
            CarVariant(engineLabel: "1.5 dCi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 115, factoryConsumption: 4.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 18_000, zeroToHundred: 11.3),
        ]),
        CarModel(id: "captur", name: "Captur", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=renault&modelFamily=captur&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 12.5),
            CarVariant(engineLabel: "1.3 TCe", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.5),
        ]),
    ])
    
    // ─── Peugeot ─────────────────────────────────────────────────
    static let peugeot = CarBrand(id: "peugeot", name: "Peugeot", logoDomain: "peugeot.com", drivetrain: .ice, models: [
        CarModel(id: "208", name: "208", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=peugeot&modelFamily=208&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 75, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 13.5),
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 8.7),
        ]),
        CarModel(id: "2008", name: "2008", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=peugeot&modelFamily=2008&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.9),
            CarVariant(engineLabel: "1.5 BlueHDi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 4.6, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 18_000, zeroToHundred: 9.0),
        ]),
        CarModel(id: "3008", name: "3008", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=peugeot&modelFamily=3008&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 9.6),
            CarVariant(engineLabel: "1.5 BlueHDi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 5.0, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 22_000, zeroToHundred: 9.8),
        ]),
    ])
    
    // ─── Citroën ─────────────────────────────────────────────────
    static let citroen = CarBrand(id: "citroen", name: "Citroën", logoDomain: "citroen.com", drivetrain: .ice, models: [
        CarModel(id: "c3", name: "C3", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=citroen&modelFamily=c3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 83, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 13.0),
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 110, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.8),
        ]),
        CarModel(id: "c3-aircross", name: "C3 Aircross", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=citroen&modelFamily=c3aircross&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 PureTech", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.2),
        ]),
    ])
    
    // ─── Opel ────────────────────────────────────────────────────
    static let opel = CarBrand(id: "opel", name: "Opel", logoDomain: "opel.com", drivetrain: .ice, models: [
        CarModel(id: "corsa", name: "Corsa", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=opel&modelFamily=corsa&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 Benzin", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 75, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 14.0),
            CarVariant(engineLabel: "1.2 Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 8.7),
        ]),
        CarModel(id: "astra", name: "Astra", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=opel&modelFamily=astra&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.0),
            CarVariant(engineLabel: "1.5 Dizel", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 130, factoryConsumption: 4.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 18_000, zeroToHundred: 9.2),
        ]),
    ])
    
    // ─── Hyundai ─────────────────────────────────────────────────
    static let hyundai = CarBrand(id: "hyundai", name: "Hyundai", logoDomain: "hyundai.com", drivetrain: .ice, models: [
        CarModel(id: "i20", name: "i20", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai&modelFamily=i20&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 5.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 10.4),
            CarVariant(engineLabel: "1.4 MPI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 100, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 12.5),
        ]),
        CarModel(id: "i30", name: "i30", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai&modelFamily=i30&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 160, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.2),
        ]),
        CarModel(id: "tucson", name: "Tucson", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai&modelFamily=tucson&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.6 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.6),
            CarVariant(engineLabel: "1.6 T-GDi Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 230, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.8),
            CarVariant(engineLabel: "1.6 CRDi", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 5.8, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 10.4),
        ]),
        CarModel(id: "bayon", name: "Bayon", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai&modelFamily=bayon&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 5.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 10.7),
            CarVariant(engineLabel: "1.4 MPI LPG", fuelType: .lpg, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 7.5, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 13_000, zeroToHundred: 12.0),
        ]),
    ])
    
    // ─── Kia ─────────────────────────────────────────────────────
    static let kia = CarBrand(id: "kia", name: "Kia", logoDomain: "kia.com", drivetrain: .ice, models: [
        CarModel(id: "ceed", name: "Ceed", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=kia&modelFamily=ceed&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 120, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.5 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 160, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.4),
        ]),
        CarModel(id: "sportage", name: "Sportage", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=kia&modelFamily=sportage&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.6 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.4),
            CarVariant(engineLabel: "1.6 T-GDi Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 230, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.8),
        ]),
        CarModel(id: "stonic", name: "Stonic", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=kia&modelFamily=stonic&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 120, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 10.0),
        ]),
    ])
    
    // ─── Nissan ──────────────────────────────────────────────────
    static let nissan = CarBrand(id: "nissan", name: "Nissan", logoDomain: "nissan.com", drivetrain: .ice, models: [
        CarModel(id: "qashqai", name: "Qashqai", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=nissan&modelFamily=qashqai&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.3 DIG-T", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 158, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.2),
            CarVariant(engineLabel: "1.5 e-POWER", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 190, factoryConsumption: 5.3, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 7.9),
        ]),
        CarModel(id: "juke", name: "Juke", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=nissan&modelFamily=juke&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 DIG-T", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 114, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 10.7),
        ]),
    ])
    
    // ─── Mazda ───────────────────────────────────────────────────
    static let mazda = CarBrand(id: "mazda", name: "Mazda", logoDomain: "mazda.com", drivetrain: .ice, models: [
        CarModel(id: "mazda3", name: "Mazda3", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mazda&modelFamily=mazda3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "2.0 Skyactiv-G", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.6),
        ]),
        CarModel(id: "cx-30", name: "CX-30", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mazda&modelFamily=cx-30&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "2.0 Skyactiv-G", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.8),
            CarVariant(engineLabel: "1.8 Skyactiv-D", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 116, factoryConsumption: 5.0, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 10.5),
        ]),
    ])
    
    // ─── Ford ────────────────────────────────────────────────────
    static let ford = CarBrand(id: "ford", name: "Ford", logoDomain: "ford.com", drivetrain: .ice, models: [
        CarModel(id: "focus", name: "Focus", yearRange: "2018-2024", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=ford&modelFamily=focus&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 EcoBoost", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 125, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.8),
            CarVariant(engineLabel: "1.5 EcoBoost", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 182, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.3),
            CarVariant(engineLabel: "1.5 EcoBlue", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 120, factoryConsumption: 4.5, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 9.6),
        ]),
        CarModel(id: "puma", name: "Puma", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=ford&modelFamily=puma&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 EcoBoost", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 125, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.8),
            CarVariant(engineLabel: "1.0 EcoBoost Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 155, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 8.7),
        ]),
        CarModel(id: "kuga", name: "Kuga", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=ford&modelFamily=kuga&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 EcoBoost", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 9.5),
            CarVariant(engineLabel: "2.5 FHEV", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 190, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.1),
        ]),
    ])
    
    // ─── Škoda ───────────────────────────────────────────────────
    static let skoda = CarBrand(id: "skoda", name: "Škoda", logoDomain: "skoda.com", drivetrain: .ice, models: [
        CarModel(id: "octavia", name: "Octavia", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=skoda&modelFamily=octavia&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.6),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.4),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 4.9, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 20_000, zeroToHundred: 8.5),
        ]),
        CarModel(id: "superb", name: "Superb", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=skoda&modelFamily=superb&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.7),
            CarVariant(engineLabel: "2.0 TDI", fuelType: .diesel, transmission: .automatic, doors: 5, horsepower: 200, factoryConsumption: 5.4, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 24_000, zeroToHundred: 7.0),
        ]),
        CarModel(id: "karoq", name: "Karoq", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=skoda&modelFamily=karoq&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 10.6),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.4),
        ]),
    ])
    
    // ─── SEAT ────────────────────────────────────────────────────
    static let seat = CarBrand(id: "seat", name: "SEAT", logoDomain: "seat.com", drivetrain: .ice, models: [
        CarModel(id: "leon", name: "Leon", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=seat&modelFamily=leon&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 5.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 10.2),
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.2),
        ]),
        CarModel(id: "ibiza", name: "Ibiza", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=seat&modelFamily=ibiza&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 MPI", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 80, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 14.0),
            CarVariant(engineLabel: "1.0 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 110, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.8),
        ]),
    ])
    
    // ─── Volvo ───────────────────────────────────────────────────
    static let volvo = CarBrand(id: "volvo", name: "Volvo", logoDomain: "volvocars.com", drivetrain: .ice, models: [
        CarModel(id: "xc40", name: "XC40", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volvo&modelFamily=xc40&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "T2 1.5", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 129, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 24_000, zeroToHundred: 10.0),
            CarVariant(engineLabel: "B4 2.0", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 197, factoryConsumption: 7.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 7.4),
        ]),
        CarModel(id: "s60", name: "S60", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volvo&modelFamily=s60&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "B4 2.0", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 197, factoryConsumption: 7.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 30_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "B5 2.0", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 250, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 34_000, zeroToHundred: 6.3),
        ]),
    ])
    
    // ─── Dacia ───────────────────────────────────────────────────
    static let dacia = CarBrand(id: "dacia", name: "Dacia", logoDomain: "dacia.com", drivetrain: .ice, models: [
        CarModel(id: "sandero", name: "Sandero", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=dacia&modelFamily=sandero&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 SCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 67, factoryConsumption: 5.9, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 8_000, zeroToHundred: 15.5),
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 9_000, zeroToHundred: 12.2),
            CarVariant(engineLabel: "1.0 TCe LPG", fuelType: .lpg, transmission: .manual, doors: 5, horsepower: 100, factoryConsumption: 7.2, defaultEnergyPrice: 22.00, avgAnnualMaintenance: 10_000, zeroToHundred: 11.5),
        ]),
        CarModel(id: "duster", name: "Duster", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=dacia&modelFamily=duster&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 90, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 12.8),
            CarVariant(engineLabel: "1.3 TCe", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 7.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 9.8),
            CarVariant(engineLabel: "1.5 dCi", fuelType: .diesel, transmission: .manual, doors: 5, horsepower: 115, factoryConsumption: 5.3, defaultEnergyPrice: 46.00, avgAnnualMaintenance: 12_000, zeroToHundred: 11.8),
        ]),
        CarModel(id: "jogger", name: "Jogger", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=dacia&modelFamily=jogger&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.0 TCe", fuelType: .gasoline, transmission: .manual, doors: 5, horsepower: 110, factoryConsumption: 6.4, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 11.0),
            CarVariant(engineLabel: "1.6 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 4.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 10.1),
        ]),
    ])
    
    // ─── Mitsubishi ──────────────────────────────────────────────
    static let mitsubishi = CarBrand(id: "mitsubishi", name: "Mitsubishi", logoDomain: "mitsubishi-motors.com", drivetrain: .ice, models: [
        CarModel(id: "asx", name: "ASX", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mitsubishi&modelFamily=asx&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.3 T-GDi", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 140, factoryConsumption: 6.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 9.5),
        ]),
        CarModel(id: "eclipse-cross", name: "Eclipse Cross", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mitsubishi&modelFamily=eclipsecross&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 Turbo", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 163, factoryConsumption: 7.7, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 9.0),
        ]),
    ])
    
    // ─── Suzuki ──────────────────────────────────────────────────
    static let suzuki = CarBrand(id: "suzuki", name: "Suzuki", logoDomain: "suzuki.com", drivetrain: .ice, models: [
        CarModel(id: "vitara", name: "Vitara", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=suzuki&modelFamily=vitara&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.4 Boosterjet", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 129, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.5),
            CarVariant(engineLabel: "1.5 Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 115, factoryConsumption: 5.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.0),
        ]),
        CarModel(id: "swift", name: "Swift", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=suzuki&modelFamily=swift&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.2 Hibrit", fuelType: .hybrid, transmission: .manual, doors: 5, horsepower: 83, factoryConsumption: 4.8, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 10_000, zeroToHundred: 12.0),
        ]),
        CarModel(id: "s-cross", name: "S-Cross", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=suzuki&modelFamily=s-cross&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.4 Boosterjet Hibrit", fuelType: .hybrid, transmission: .automatic, doors: 5, horsepower: 129, factoryConsumption: 6.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 14_000, zeroToHundred: 9.5),
        ]),
    ])
    
    // ─── Chevrolet ───────────────────────────────────────────────
    static let chevrolet = CarBrand(id: "chevrolet", name: "Chevrolet", logoDomain: "chevrolet.com", drivetrain: .ice, models: [
        CarModel(id: "aveo", name: "Aveo", yearRange: "2018-2023", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=chevrolet&modelFamily=aveo&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .manual, doors: 4, horsepower: 100, factoryConsumption: 6.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 12_000, zeroToHundred: 12.2),
            CarVariant(engineLabel: "1.4 Benzin", fuelType: .gasoline, transmission: .automatic, doors: 4, horsepower: 100, factoryConsumption: 7.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 13_000, zeroToHundred: 13.0),
        ]),
    ])
    
    // ─── Cupra ───────────────────────────────────────────────────
    static let cupra = CarBrand(id: "cupra", name: "Cupra", logoDomain: "cupraofficial.com", drivetrain: .ice, models: [
        CarModel(id: "formentor", name: "Formentor", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=cupra&modelFamily=formentor&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.6, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 20_000, zeroToHundred: 8.2),
            CarVariant(engineLabel: "2.0 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 310, factoryConsumption: 8.0, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 28_000, zeroToHundred: 4.9),
        ]),
        CarModel(id: "leon-cupra", name: "Leon", yearRange: "2020-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=cupra&modelFamily=leon&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5 TSI", fuelType: .gasoline, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 6.2, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 18_000, zeroToHundred: 8.2),
        ]),
    ])
    
    // ─── MINI ───────────────────────
    static let miniCooper = CarBrand(id: "mini", name: "MINI", logoDomain: "mini.com", drivetrain: .ice, models: [
        CarModel(id: "cooper", name: "Cooper", yearRange: "2019-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mini&modelFamily=cooper&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "1.5", fuelType: .gasoline, transmission: .automatic, doors: 3, horsepower: 136, factoryConsumption: 5.5, defaultEnergyPrice: 44.50, avgAnnualMaintenance: 16_000, zeroToHundred: 8.1)
        ])
    ])

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    
    static let evBrands: [CarBrand] = [
        tesla, togg, bmwEV, mercedesEV, hyundaiEV, kiaEV,
        vwEV, audiEV, porscheEV, volvoEV, mgEV, bydEV,
        cupraEV, miniEV, peugeotEV, renaultEV, opelEV
    ]
    
    // ─── Tesla ───────────────────────────────────────────────────
    static let tesla = CarBrand(id: "tesla", name: "Tesla", logoDomain: "tesla.com", drivetrain: .ev, models: [
        CarModel(id: "model3", name: "Model 3", yearRange: "2021-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=tesla&modelFamily=model3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard Range", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 283, factoryConsumption: 14.9, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 6.1),
            CarVariant(engineLabel: "Long Range AWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 366, factoryConsumption: 14.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 4.4),
            CarVariant(engineLabel: "Performance", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 510, factoryConsumption: 15.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 3.3),
        ]),
        CarModel(id: "modely", name: "Model Y", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=tesla&modelFamily=modely&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard Range", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 299, factoryConsumption: 16.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 6.9),
            CarVariant(engineLabel: "Long Range AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 384, factoryConsumption: 15.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 5.0),
            CarVariant(engineLabel: "Performance", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 510, factoryConsumption: 17.1, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_250, zeroToHundred: 3.7),
        ]),
        CarModel(id: "models", name: "Model S", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=tesla&modelFamily=models&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Dual Motor AWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 670, factoryConsumption: 18.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 3.2),
        ]),
    ])
    
    // ─── TOGG ────────────────────────────────────────────────────
    static let togg = CarBrand(id: "togg", name: "TOGG", logoDomain: "togg.com.tr", drivetrain: .ev, models: [
        CarModel(id: "t10x", name: "T10X", yearRange: "2023-2025", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/5/5c/Togg_T10X_Grey.jpg/800px-Togg_T10X_Grey.jpg", variants: [
            CarVariant(engineLabel: "RWD Standard", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 200, factoryConsumption: 18.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.6),
            CarVariant(engineLabel: "RWD Long Range", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 218, factoryConsumption: 17.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.6),
            CarVariant(engineLabel: "AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 400, factoryConsumption: 20.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 4.8),
        ]),
        CarModel(id: "t10f", name: "T10F", yearRange: "2025", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Togg_T10F_front.jpg/800px-Togg_T10F_front.jpg", variants: [
            CarVariant(engineLabel: "RWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 218, factoryConsumption: 16.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.8),
        ]),
    ])
    
    // ─── BMW EV ──────────────────────────────────────────────────
    static let bmwEV = CarBrand(id: "bmw-ev", name: "BMW", logoDomain: "bmw.com", drivetrain: .ev, models: [
        CarModel(id: "i4", name: "i4", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw-ev&modelFamily=i4&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "eDrive35", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 286, factoryConsumption: 15.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 6.0),
            CarVariant(engineLabel: "eDrive40", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 340, factoryConsumption: 16.1, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 5.7),
            CarVariant(engineLabel: "M50", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 544, factoryConsumption: 18.1, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 5_000, zeroToHundred: 3.9),
        ]),
        CarModel(id: "ix1", name: "iX1", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw-ev&modelFamily=ix1&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "eDrive20", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 16.4, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 8.6),
            CarVariant(engineLabel: "xDrive30", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 313, factoryConsumption: 17.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 5.6),
        ]),
        CarModel(id: "ix3", name: "iX3", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=bmw-ev&modelFamily=ix3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "eDrive", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 286, factoryConsumption: 18.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 6.8),
        ]),
    ])
    
    // ─── Mercedes EV ─────────────────────────────────────────────
    static let mercedesEV = CarBrand(id: "mercedes-ev", name: "Mercedes-Benz", logoDomain: "mercedes-benz.com", drivetrain: .ev, models: [
        CarModel(id: "eqa", name: "EQA", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-ev&modelFamily=eqa&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "EQA 250", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 190, factoryConsumption: 17.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 8.6),
            CarVariant(engineLabel: "EQA 300 4MATIC", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 228, factoryConsumption: 18.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_500, zeroToHundred: 7.7),
        ]),
        CarModel(id: "eqb", name: "EQB", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-ev&modelFamily=eqb&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "EQB 250+", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 190, factoryConsumption: 18.1, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 8.9),
        ]),
        CarModel(id: "eqe", name: "EQE", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mercedes-ev&modelFamily=eqe&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "EQE 300", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 245, factoryConsumption: 16.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 5_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "EQE 350+", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 292, factoryConsumption: 17.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 5_500, zeroToHundred: 6.4),
        ]),
    ])
    
    // ─── Hyundai EV ──────────────────────────────────────────────
    static let hyundaiEV = CarBrand(id: "hyundai-ev", name: "Hyundai", logoDomain: "hyundai.com", drivetrain: .ev, models: [
        CarModel(id: "ioniq5", name: "IONIQ 5", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai-ev&modelFamily=ioniq5&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard Range RWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 16.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 8.5),
            CarVariant(engineLabel: "Long Range RWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 229, factoryConsumption: 16.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "Long Range AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 325, factoryConsumption: 18.1, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_250, zeroToHundred: 5.2),
        ]),
        CarModel(id: "ioniq6", name: "IONIQ 6", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai-ev&modelFamily=ioniq6&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Long Range RWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 229, factoryConsumption: 14.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 7.4),
            CarVariant(engineLabel: "Long Range AWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 325, factoryConsumption: 15.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 5.1),
        ]),
        CarModel(id: "kona-ev", name: "Kona Electric", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=hyundai-ev&modelFamily=konaelectric&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard Range", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 156, factoryConsumption: 14.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 8.8),
            CarVariant(engineLabel: "Long Range", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 218, factoryConsumption: 15.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 7.8),
        ]),
    ])
    
    // ─── Kia EV ──────────────────────────────────────────────────
    static let kiaEV = CarBrand(id: "kia-ev", name: "Kia", logoDomain: "kia.com", drivetrain: .ev, models: [
        CarModel(id: "ev6", name: "EV6", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=kia-ev&modelFamily=ev6&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard Range RWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 16.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 8.5),
            CarVariant(engineLabel: "Long Range RWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 229, factoryConsumption: 16.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 7.3),
            CarVariant(engineLabel: "Long Range AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 325, factoryConsumption: 17.2, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_250, zeroToHundred: 5.2),
            CarVariant(engineLabel: "GT", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 585, factoryConsumption: 20.6, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 3.5),
        ]),
        CarModel(id: "niro-ev", name: "Niro EV", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=kia-ev&modelFamily=niroev&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "64.8 kWh", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 16.2, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.8),
        ]),
    ])
    
    // ─── VW EV ───────────────────────────────────────────────────
    static let vwEV = CarBrand(id: "vw-ev", name: "Volkswagen", logoDomain: "volkswagen.com", drivetrain: .ev, models: [
        CarModel(id: "id3", name: "ID.3", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=vw-ev&modelFamily=id.3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Pure (58 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 15.4, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 8.9),
            CarVariant(engineLabel: "Pro (77 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 15.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 7.9),
        ]),
        CarModel(id: "id4", name: "ID.4", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=vw-ev&modelFamily=id.4&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Pure (52 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 16.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 9.0),
            CarVariant(engineLabel: "Pro (77 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 16.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "GTX AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 299, factoryConsumption: 17.4, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 6.3),
        ]),
    ])
    
    // ─── Audi EV ─────────────────────────────────────────────────
    static let audiEV = CarBrand(id: "audi-ev", name: "Audi", logoDomain: "audi.com", drivetrain: .ev, models: [
        CarModel(id: "q4-etron", name: "Q4 e-tron", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=audi-ev&modelFamily=q4e-tron&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "35 e-tron", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 17.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 9.0),
            CarVariant(engineLabel: "40 e-tron", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 17.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 8.5),
            CarVariant(engineLabel: "50 e-tron quattro", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 299, factoryConsumption: 18.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_500, zeroToHundred: 6.2),
        ]),
        CarModel(id: "q8-etron", name: "Q8 e-tron", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=audi-ev&modelFamily=q8e-tron&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "50 quattro", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 340, factoryConsumption: 20.1, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 6_000, zeroToHundred: 6.0),
            CarVariant(engineLabel: "55 quattro", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 408, factoryConsumption: 20.6, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 7_000, zeroToHundred: 5.6),
        ]),
    ])
    
    // ─── Porsche EV ──────────────────────────────────────────────
    static let porscheEV = CarBrand(id: "porsche-ev", name: "Porsche", logoDomain: "porsche.com", drivetrain: .ev, models: [
        CarModel(id: "taycan", name: "Taycan", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=porsche-ev&modelFamily=taycan&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "RWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 408, factoryConsumption: 19.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 7_500, zeroToHundred: 5.4),
            CarVariant(engineLabel: "4S", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 530, factoryConsumption: 20.4, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 9_000, zeroToHundred: 4.0),
            CarVariant(engineLabel: "Turbo", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 680, factoryConsumption: 21.6, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 11_000, zeroToHundred: 3.2),
        ]),
    ])
    
    // ─── Volvo EV ────────────────────────────────────────────────
    static let volvoEV = CarBrand(id: "volvo-ev", name: "Volvo", logoDomain: "volvocars.com", drivetrain: .ev, models: [
        CarModel(id: "ex30", name: "EX30", yearRange: "2024-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volvo-ev&modelFamily=ex30&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Single Motor", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 272, factoryConsumption: 15.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 5.3),
            CarVariant(engineLabel: "Twin Motor AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 428, factoryConsumption: 16.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 3.6),
        ]),
        CarModel(id: "xc40-ev", name: "EX40", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=volvo-ev&modelFamily=ex40&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Single Motor", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 238, factoryConsumption: 17.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 7.4),
            CarVariant(engineLabel: "Twin Motor AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 408, factoryConsumption: 19.2, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 4.7),
        ]),
    ])
    
    // ─── MG EV ───────────────────────────────────────────────────
    static let mgEV = CarBrand(id: "mg-ev", name: "MG", logoDomain: "mgmotor.eu", drivetrain: .ev, models: [
        CarModel(id: "mg4", name: "MG4", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mg-ev&modelFamily=mg4&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard (51 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 170, factoryConsumption: 15.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_250, zeroToHundred: 7.7),
            CarVariant(engineLabel: "Long Range (64 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 15.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.7),
            CarVariant(engineLabel: "XPOWER AWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 435, factoryConsumption: 18.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 3.8),
        ]),
        CarModel(id: "marvel-r", name: "Marvel R", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mg-ev&modelFamily=marvelr&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "RWD", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 180, factoryConsumption: 17.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 7.9),
            CarVariant(engineLabel: "AWD Performance", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 288, factoryConsumption: 18.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_250, zeroToHundred: 4.9),
        ]),
        CarModel(id: "zs-ev", name: "ZS EV", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mg-ev&modelFamily=zsev&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard (51 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 177, factoryConsumption: 16.7, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_250, zeroToHundred: 8.2),
            CarVariant(engineLabel: "Long Range (72 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 177, factoryConsumption: 17.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 8.2),
        ]),
    ])
    
    // ─── BYD EV ──────────────────────────────────────────────────
    static let bydEV = CarBrand(id: "byd", name: "BYD", logoDomain: "byd.com", drivetrain: .ev, models: [
        CarModel(id: "atto3", name: "Atto 3", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=byd&modelFamily=atto3&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Standard Range", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 16.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.3),
            CarVariant(engineLabel: "Long Range", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 15.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.3),
        ]),
        CarModel(id: "seal", name: "Seal", yearRange: "2024-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=byd&modelFamily=seal&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Dynamic (61 kWh)", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 204, factoryConsumption: 14.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 7.5),
            CarVariant(engineLabel: "Premium (82 kWh)", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 313, factoryConsumption: 15.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 5.9),
            CarVariant(engineLabel: "Excellence AWD", fuelType: .electric, transmission: .automatic, doors: 4, horsepower: 530, factoryConsumption: 17.2, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 3.8),
        ]),
        CarModel(id: "dolphin", name: "Dolphin", yearRange: "2024-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=byd&modelFamily=dolphin&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Active (44 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 95, factoryConsumption: 13.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_000, zeroToHundred: 12.3),
            CarVariant(engineLabel: "Comfort (60 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 204, factoryConsumption: 13.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_250, zeroToHundred: 7.0),
        ]),
    ])
    
    // ─── Cupra EV ────────────────────────────────────────────────
    static let cupraEV = CarBrand(id: "cupra-ev", name: "Cupra", logoDomain: "cupraofficial.com", drivetrain: .ev, models: [
        CarModel(id: "born", name: "Born", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=cupra-ev&modelFamily=born&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "110 kW (58 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 150, factoryConsumption: 15.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 8.9),
            CarVariant(engineLabel: "170 kW (77 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 231, factoryConsumption: 15.9, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 7.0),
        ]),
        CarModel(id: "tavascan", name: "Tavascan", yearRange: "2024-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=cupra-ev&modelFamily=tavascan&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Endurance (77 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 286, factoryConsumption: 17.4, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_500, zeroToHundred: 6.8),
            CarVariant(engineLabel: "VZ AWD (77 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 340, factoryConsumption: 18.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 4_000, zeroToHundred: 5.6),
        ]),
    ])
    
    // ─── MINI EV ─────────────────────────────────────────────────
    static let miniEV = CarBrand(id: "mini-ev", name: "MINI", logoDomain: "mini.com", drivetrain: .ev, models: [
        CarModel(id: "cooper-se", name: "Cooper SE", yearRange: "2024-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=mini-ev&modelFamily=cooperse&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "E (40.7 kWh)", fuelType: .electric, transmission: .automatic, doors: 3, horsepower: 184, factoryConsumption: 14.6, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.3),
            CarVariant(engineLabel: "SE (54.2 kWh)", fuelType: .electric, transmission: .automatic, doors: 3, horsepower: 218, factoryConsumption: 15.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 6.7),
        ]),
    ])

    // ─── Peugeot EV ──────────────────────────────────────────────
    static let peugeotEV = CarBrand(id: "peugeot-ev", name: "Peugeot", logoDomain: "peugeot.com", drivetrain: .ev, models: [
        CarModel(id: "e-208", name: "e-208", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=peugeot-ev&modelFamily=e-208&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "50 kWh", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 15.2, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_250, zeroToHundred: 8.1),
            CarVariant(engineLabel: "54 kWh GT", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 156, factoryConsumption: 15.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.9),
        ]),
        CarModel(id: "e-2008", name: "e-2008", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=peugeot-ev&modelFamily=e-2008&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "54 kWh", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 156, factoryConsumption: 17.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 8.7),
        ]),
    ])
    
    // ─── Renault EV ──────────────────────────────────────────────
    static let renaultEV = CarBrand(id: "renault-ev", name: "Renault", logoDomain: "renault.com", drivetrain: .ev, models: [
        CarModel(id: "megane-e-tech", name: "Megane E-Tech", yearRange: "2023-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=renault-ev&modelFamily=meganee-tech&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "EV40 (40 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 131, factoryConsumption: 15.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 10.0),
            CarVariant(engineLabel: "EV60 (60 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 218, factoryConsumption: 15.5, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 7.4),
        ]),
        CarModel(id: "scenic-e-tech", name: "Scenic E-Tech", yearRange: "2024-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=renault-ev&modelFamily=scenice-tech&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "Long Range (87 kWh)", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 220, factoryConsumption: 17.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 3_000, zeroToHundred: 8.4),
        ]),
    ])
    
    // ─── Opel EV ─────────────────────────────────────────────────
    static let opelEV = CarBrand(id: "opel-ev", name: "Opel", logoDomain: "opel.com", drivetrain: .ev, models: [
        CarModel(id: "corsa-e", name: "Corsa Electric", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=opel-ev&modelFamily=corsaelectric&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "50 kWh", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 136, factoryConsumption: 15.3, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_250, zeroToHundred: 8.1),
            CarVariant(engineLabel: "54 kWh GS", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 156, factoryConsumption: 15.0, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_500, zeroToHundred: 7.9),
        ]),
        CarModel(id: "mokka-e", name: "Mokka Electric", yearRange: "2022-2025", imageUrl: "https://cdn.imagin.studio/getImage?customer=hrjavascript-mastery&make=opel-ev&modelFamily=mokkaelectric&zoomType=fullscreen", variants: [
            CarVariant(engineLabel: "54 kWh", fuelType: .electric, transmission: .automatic, doors: 5, horsepower: 156, factoryConsumption: 16.8, defaultEnergyPrice: 7.77, avgAnnualMaintenance: 2_750, zeroToHundred: 9.0),
        ]),
    ])
}
