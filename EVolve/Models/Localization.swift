import Foundation


enum AppLanguage: String, CaseIterable, Identifiable {
    case turkish = "tr"
    case english = "en"
    case french = "fr"
    case spanish = "es"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .turkish: return "Türkçe"
        case .english: return "English"
        case .french: return "Français"
        case .spanish: return "Español"
        }
    }
    
    var flag: String {
        switch self {
        case .turkish: return "🇹🇷"
        case .english: return "🇬🇧"
        case .french: return "🇫🇷"
        case .spanish: return "🇪🇸"
        }
    }
}


enum L10nKey {
    case appTagline
    
    case selectionTitle
    case selectionSubtitle
    case yourCar
    case yourCarDesc
    case evAlternative
    case evAlternativeDesc
    case selectBrand
    case selectModel
    case selectVariant
    case searchPlaceholder
    case continueButton
    case doors
    case hp
    case automatic
    case manual
    
    case mileageTitle
    case mileageSubtitle
    case mileagePlaceholder
    case quickSelect
    case customizeParams
    case customizeParamsDesc
    case calculateButton
    case stepOf(Int, Int)
    case back
    case current
    case alternative
    
    case paramsTitle
    case paramsDone
    case paramsReset
    case iceVehicle
    case evVehicle
    case timeFactors
    case fuelConsumption
    case fuelPrice
    case annualMaintenance
    case energyConsumption
    case electricityPrice
    case evHomeEnergyPrice
    case evPublicEnergyPrice
    case evHomeChargingRatio
    case annualDriving
    case minutesPerStop
    case tankRange
    case iceMaintenanceHrs
    case evMaintenanceHrs
    case evFastChargingMinutes
    
    case resultsTitle
    case moneySaved
    case timeSaved
    case lessThanIce
    case hours
    case days
    case lostAtStations
    case costComparison
    case fuelEnergy
    case maintenance
    case timeLost
    case showDetails
    case hideDetails
    case startOver
    case detailedBreakdown
    case iceFuelCost
    case evEnergyCost
    case iceMaintenance
    case evMaintenance
    case gasStationVisits
    case evHomeCharging
    case iceShopTime
    case evServiceTime
    case costPerKm
    case iceTotal
    case evTotal
    case consumed
    case visits
    case plugUnplug
    case perYear
    
    case settings
    case language
    case about
    case version
    
    case lPer100km
    case kwhPer100km
    case tlPerLiter
    case tlPerKwh
    case tlPerYear
    case kmPerYear
    case minutes
    case km
    case hrs
    case ownershipAndUsage
    case carOwnership
    case yearsUnit
    case carValue
    case annualDepreciation
    case annualTax
    case insuranceAndCasco
    case homeChargerInstallCost
    case operatingCostOnly
    case includeCarPrice
    case totalEvSavings
    case totalIceAdvantage
    case annualAverageDiff
    case evolveAnalysisTitle
    case includeCarPriceContext
    case operatingCostContext
    case yourProfit
    case yourCost
    case netPrefix
    case tax
    case insurance
    case carPriceAndDepreciation
    case homeChargerInstallBreakdown
    case total
    case loadingText1
    case loadingText2
    case loadingText3
    case loadingText4
    case loadingText5
    case scenarioSummary
    case savingsTextEv
    case savingsTextIce
    case ifYouChoose
    case insteadOf
    case inYearsOfScenario
    case decisionCenterTab
    case detailedAnalysisTab
    case suitabilityScore
    case evIsFavorable
    case iceIsFavorable
    case breakEvenSummary
    case immediateSavingsSummary
    case decisionInsights
    case whatIfSimulator
    case annualKmTitle
    case yearsOfOwnershipTitle
    case homeChargeRatioTitle
    case gasPriceTitle
    case insightHighHomeCharge
    case insightLowHomeCharge
    case insightHighMileage
    case insightFastBreakEven
    case insightSlowBreakEven
    case insightTimeSaved
    case scenarioComparisonTab
    case monthlyBudgetTitle
    case monthlyBudgetSubtitle
    case scenarioCurrentTitle
    case scenarioCurrentSubtitle
    case scenarioPublicTitle
    case scenarioPublicSubtitle
    case scenarioHighMileageTitle
    case scenarioHighMileageSubtitle
    case monthlyDiff
    case smartDecisionSummary
    case publicChargingProfit
    case publicChargingLoss
    case publicChargingWarning
    case savedToGarage
    case chargingPlanTab
    case chargingPlanTitle
    case chargingPlanSubtitle
    case weeklyProfile
    case week
    case weeklyProfileDesc
    case chargingFrequency
    case lessThanOnce
    case timesAWeek
    case estimatedRangeText
    case weeklyCostComparison
    case homeCharging
    case publicCharging
    case iceCost
    case myGarage
    case garageEmpty
    case monthlyBudgetTab
    case monthlyFuel
    case monthlyMaintenance
    case monthlyTax
    case monthlyInsurance
    case monthlyDepreciation



}


@MainActor
final class Localization: ObservableObject {
    
    static let shared = Localization()
    
    @Published var current: AppLanguage {
        didSet {
            UserDefaults.standard.set(current.rawValue, forKey: "app_language")
        }
    }
    
    private init() {
        let saved = UserDefaults.standard.string(forKey: "app_language") ?? "tr"
        self.current = AppLanguage(rawValue: saved) ?? .turkish
    }
    
    func t(_ key: L10nKey) -> String {
        switch current {
        case .turkish: return turkish(key)
        case .english: return english(key)
        case .french: return french(key)
        case .spanish: return spanish(key)
        }
    }
    
    
    private func turkish(_ key: L10nKey) -> String {
        switch key {
        case .appTagline: return "Gerçek maliyetini hesapla"
        case .selectionTitle: return "Araçlarını Seç"
        case .selectionSubtitle: return "Karşılaştırmak istediğin araçları belirle"
        case .yourCar: return "Mevcut Aracın"
        case .yourCarDesc: return "Şu an kullandığın araç"
        case .evAlternative: return "EV Alternatifi"
        case .evAlternativeDesc: return "Keşke alsaydım dediğin elektrikli"
        case .selectBrand: return "Marka Seç"
        case .selectModel: return "Model Seç"
        case .selectVariant: return "Varyant Seç"
        case .searchPlaceholder: return "Ara..."
        case .continueButton: return "Devam Et"
        case .doors: return "Kapı"
        case .hp: return "bg"
        case .automatic: return "Otomatik"
        case .manual: return "Manuel"
        case .mileageTitle: return "Yıllık Sürüş Mesafesi"
        case .mileageSubtitle: return "Yılda ortalama kaç km yol yapıyorsunuz?"
        case .mileagePlaceholder: return "15.000"
        case .quickSelect: return "Hızlı Seç"
        case .customizeParams: return "Parametreleri Düzenle"
        case .customizeParamsDesc: return "Fabrika verilerini kendi gerçek değerlerinle değiştir"
        case .calculateButton: return "Fırsat Maliyetini Hesapla"
        case .stepOf(let c, let t): return "Adım \(c)/\(t)"
        case .back: return "Geri"
        case .current: return "Mevcut"
        case .alternative: return "Alternatif"
        case .paramsTitle: return "Parametreler"
        case .paramsDone: return "Tamam"
        case .paramsReset: return "Fabrika Ayarlarına Sıfırla"
        case .iceVehicle: return "Yakıtlı Araç"
        case .evVehicle: return "Elektrikli Araç"
        case .timeFactors: return "Zaman Faktörleri"
        case .fuelConsumption: return "Yakıt Tüketimi"
        case .fuelPrice: return "Yakıt Fiyatı"
        case .annualMaintenance: return "Yıllık Bakım"
        case .energyConsumption: return "Enerji Tüketimi"
        case .electricityPrice: return "Elektrik Fiyatı"
        case .evHomeEnergyPrice: return "Ev Elektriği Fiyatı"
        case .evPublicEnergyPrice: return "Hızlı Şarj Fiyatı"
        case .evHomeChargingRatio: return "Evde Şarj Oranı"
        case .annualDriving: return "Yıllık Sürüş Mesafesi"
        case .minutesPerStop: return "Benzinlik Başına Süre"
        case .tankRange: return "Depo Menzili"
        case .iceMaintenanceHrs: return "Yakıtlı Bakım Süresi/Yıl"
        case .evMaintenanceHrs: return "EV Bakım Süresi/Yıl"
        case .evFastChargingMinutes: return "Hızlı Şarj Süresi"
        case .resultsTitle: return "Sonuçlar"
        case .moneySaved: return "Yıllık Yakıt ve Bakım Tasarrufu"
        case .timeSaved: return "Benzinlikte Harcanmayan Zaman"
        case .lessThanIce: return "daha az harcama"
        case .hours: return "saat"
        case .days: return "gün"
        case .lostAtStations: return "Benzinliklerde ve tamircilerde kaybedilen"
        case .costComparison: return "Maliyet Karşılaştırması"
        case .fuelEnergy: return "Yakıt / Enerji"
        case .maintenance: return "Bakım"
        case .timeLost: return "Kaybedilen Zaman"
        case .showDetails: return "Detayları Göster"
        case .hideDetails: return "Detayları Gizle"
        case .startOver: return "Baştan Başla"
        case .detailedBreakdown: return "Detaylı Döküm"
        case .iceFuelCost: return "Yakıt Maliyeti"
        case .evEnergyCost: return "Enerji Maliyeti"
        case .iceMaintenance: return "Yakıtlı Bakım"
        case .evMaintenance: return "EV Bakım"
        case .gasStationVisits: return "Benzinlik Ziyaretleri"
        case .evHomeCharging: return "Ev Şarjı"
        case .iceShopTime: return "Tamirci Süresi"
        case .evServiceTime: return "EV Servis Süresi"
        case .costPerKm: return "Kilometre Başına Maliyet"
        case .iceTotal: return "Yakıtlı Toplam"
        case .evTotal: return "EV Toplam"
        case .consumed: return "harcandı"
        case .visits: return "ziyaret"
        case .plugUnplug: return "~2 dk/hafta tak-çıkar"
        case .perYear: return "/yıl"
        case .settings: return "Ayarlar"
        case .language: return "Dil"
        case .about: return "Hakkında"
        case .version: return "Sürüm"
        case .lPer100km: return "L/100km"
        case .kwhPer100km: return "kWh/100km"
        case .tlPerLiter: return "₺/L"
        case .tlPerKwh: return "₺/kWh"
        case .tlPerYear: return "₺/yıl"
        case .kmPerYear: return "km/yıl"
        case .minutes: return "dk"
        case .km: return "km"
        case .hrs: return "sa"
        case .ownershipAndUsage: return "Sahip Olma Süresi & Kullanım"
        case .carOwnership: return "Araç Sahipliği"
        case .yearsUnit: return "Yıl"
        case .carValue: return "Araç Değeri"
        case .annualDepreciation: return "Yıllık Değer Kaybı"
        case .annualTax: return "Yıllık MTV"
        case .insuranceAndCasco: return "Sigorta & Kasko"
        case .homeChargerInstallCost: return "Ev Şarj İstasyonu (Kurulum)"
        case .operatingCostOnly: return "Sadece Kullanım Maliyeti"
        case .includeCarPrice: return "Araç Fiyatı Dahil"
        case .totalEvSavings: return "Toplam EV Tasarrufu"
        case .totalIceAdvantage: return "Toplam Yakıtlı Avantajı"
        case .annualAverageDiff: return "Yıllık ortalama fark: ₺"
        case .evolveAnalysisTitle: return "EVolve Analizi"
        case .includeCarPriceContext: return "Araç alım ve değer kaybı dahil edildiğinde"
        case .operatingCostContext: return "Sadece kullanım maliyeti (yakıt ve bakım) baz alındığında"
        case .yourProfit: return "Kazancınız"
        case .yourCost: return "Maliyetiniz"
        case .netPrefix: return "Net "
        case .tax: return "Vergi"
        case .insurance: return "Sigorta"
        case .carPriceAndDepreciation: return "Araç Fiyatı/Değer Kaybı"
        case .homeChargerInstallBreakdown: return "Ev Şarjı (Kurulum)"
        case .total: return "Toplam"
        case .loadingText1: return "EVolve sizin için kilometrelerce yol gidiyor"
        case .loadingText2: return "Amortisman ve şarj süreleri hesaplanıyor"
        case .loadingText3: return "EVolve arabanızı şarj ediyor"
        case .loadingText4: return "Tasarruf verileri analiz ediliyor"
        case .loadingText5: return "Uzun vadeli sonuçlar hazırlanıyor"
        case .scenarioSummary: return "{years} Yıllık Senaryo • {km} km Toplam"
        case .savingsTextEv: return "toplam ₺{total}, yılda ortalama ₺{annual} tasarruf sağlayacaktır"
        case .savingsTextIce: return "₺{total} daha maliyetli olacaktır"

        case .ifYouChoose: return "eğer"
        case .insteadOf: return "yerine"
        case .inYearsOfScenario: return "{years} yıllık kullanım senaryosunda"

        case .decisionCenterTab: return "Karar Merkezi"
        case .detailedAnalysisTab: return "Detaylı Analiz"
        case .suitabilityScore: return "Uygunluk Skoru"
        case .evIsFavorable: return "Elektrikli Araç Mantıklı"
        case .iceIsFavorable: return "İçten Yanmalı Araç Mantıklı"
        case .breakEvenSummary: return "Kullanım biçiminize göre elektrikli araç daha avantajlı. Yüksek satın alma farkı yaklaşık {years} yılda işletim tasarrufları ile kapanıyor."
        case .immediateSavingsSummary: return "Elektrikli araç, satın alma maliyeti dahil anında tasarruf etmenizi sağlıyor."
        case .decisionInsights: return "Nedenler & Gerekçeler"
        case .whatIfSimulator: return "Ya Şöyle Olursa?"
        case .annualKmTitle: return "Yıllık Kullanım"
        case .yearsOfOwnershipTitle: return "Kullanım Süresi"
        case .homeChargeRatioTitle: return "Evde Şarj Oranı"
        case .gasPriceTitle: return "Benzin Fiyatı (Litre)"
        case .insightHighHomeCharge: return "Evde şarj oranının yüksek olması EV'yi finansal açıdan çok avantajlı kılıyor."
        case .insightLowHomeCharge: return "Ağırlıklı olarak halka açık hızlı şarj kullanmanız, EV'nin yakıt tasarrufunu azaltıyor."
        case .insightHighMileage: return "Yüksek yıllık kilometre, EV'nin fiyat farkını çok daha hızlı kapatmasını sağlar."
        case .insightFastBreakEven: return "Satın alma fiyatı farkını 3 yıldan daha kısa sürede amorti ediyorsunuz."
        case .insightSlowBreakEven: return "Fiyat farkını amorti etmek 8 yıldan fazla sürüyor. Yatırım getirisi düşük."
        case .insightTimeSaved: return "EV'yi evde şarj etmek sizi benzinlikte ve serviste geçireceğiniz uzun saatlerden kurtaracak."
        case .scenarioComparisonTab: return "Senaryolar"
        case .monthlyBudgetTitle: return "Aylık Bütçe Senaryoları"
        case .monthlyBudgetSubtitle: return "Farklı kullanım senaryolarında aylık cebinizden çıkacak net miktarı görün."
        case .scenarioCurrentTitle: return "Mevcut Kullanımınız"
        case .scenarioCurrentSubtitle: return "Yılda %@ km, %%%@ evden şarj"
        case .scenarioPublicTitle: return "Sadece Hızlı Şarj (DC)"
        case .scenarioPublicSubtitle: return "Evde şarj imkanınızın hiç olmadığını varsayarsak"
        case .scenarioHighMileageTitle: return "Yoğun Kullanım (+%50)"
        case .scenarioHighMileageSubtitle: return "Yılda %@ km yaparsanız"
        case .monthlyDiff: return "Aylık Fark"
        case .smartDecisionSummary: return "Akıllı Karar Özeti"
        case .publicChargingProfit: return "Sadece dışarıda hızlı şarj kullansanız bile aylık ₺%@ işletim kârınız oluyor. Yoğun kullanımda ise bu avantaj ₺%@ seviyesine çıkıyor."
        case .publicChargingLoss: return "Dışarıdan hızlı şarj kullanmak maliyeti çok artırıyor (Aylık zarar: ₺%@). Elektrikli aracın avantajlı kalması için ev veya iş yerinden şarj imkanı şart."
        case .publicChargingWarning: return "Hızlı şarj fiyatlarıyla ICE daha avantajlı"
        case .savedToGarage: return "Garaja Kaydedildi"
        case .chargingPlanTab: return "Şarj Planı"
        case .chargingPlanTitle: return "Şarj Planlayıcı"
        case .chargingPlanSubtitle: return "Haftalık kullanım alışkanlıklarınıza göre şarj rutininiz ve maliyetleriniz."
        case .weeklyProfile: return "Haftalık Sürüş"
        case .week: return "hafta"
        case .weeklyProfileDesc: return "Yıllık kullanımınıza göre haftada ortalama %@ km yol yapıyorsunuz."
        case .chargingFrequency: return "Şarj Sıklığı"
        case .lessThanOnce: return "Haftada 1'den az"
        case .timesAWeek: return "Haftada %@ kez"
        case .estimatedRangeText: return "Tam şarj ile tahmini menzil: %@ km"
        case .weeklyCostComparison: return "Haftalık Enerji Maliyeti"
        case .homeCharging: return "Evden Şarj"
        case .publicCharging: return "Hızlı Şarj (DC)"
        case .iceCost: return "Benzin/Dizel"
        case .myGarage: return "Garajım"
        case .garageEmpty: return "Garajınız henüz boş."
        case .monthlyBudgetTab: return "Aylık Bütçe"
        case .monthlyFuel: return "Enerji / Yakıt"
        case .monthlyMaintenance: return "Bakım"
        case .monthlyTax: return "Vergi"
        case .monthlyInsurance: return "Kasko & Sigorta"
        case .monthlyDepreciation: return "Değer Kaybı"




        }
    }
    
    
    private func english(_ key: L10nKey) -> String {
        switch key {
        case .appTagline: return "Calculate the real cost"
        case .selectionTitle: return "Select Your Cars"
        case .selectionSubtitle: return "Pick the vehicles you want to compare"
        case .yourCar: return "Your Current Car"
        case .yourCarDesc: return "The car you're driving now"
        case .evAlternative: return "EV Alternative"
        case .evAlternativeDesc: return "The electric you wish you had"
        case .selectBrand: return "Select Brand"
        case .selectModel: return "Select Model"
        case .selectVariant: return "Select Variant"
        case .searchPlaceholder: return "Search..."
        case .continueButton: return "Continue"
        case .doors: return "doors"
        case .hp: return "hp"
        case .automatic: return "Auto"
        case .manual: return "Manual"
        case .mileageTitle: return "Annual Mileage"
        case .mileageSubtitle: return "How many km do you drive per year?"
        case .mileagePlaceholder: return "15,000"
        case .quickSelect: return "Quick Select"
        case .customizeParams: return "Customize Parameters"
        case .customizeParamsDesc: return "Override factory defaults with your real data"
        case .calculateButton: return "Calculate Opportunity Cost"
        case .stepOf(let c, let t): return "Step \(c) of \(t)"
        case .back: return "Back"
        case .current: return "Current"
        case .alternative: return "Alternative"
        case .paramsTitle: return "Parameters"
        case .paramsDone: return "Done"
        case .paramsReset: return "Reset to Factory Defaults"
        case .iceVehicle: return "ICE Vehicle"
        case .evVehicle: return "EV Vehicle"
        case .timeFactors: return "Time Factors"
        case .fuelConsumption: return "Fuel Consumption"
        case .fuelPrice: return "Fuel Price"
        case .annualMaintenance: return "Annual Maintenance"
        case .energyConsumption: return "Energy Consumption"
        case .electricityPrice: return "Electricity Price"
        case .evHomeEnergyPrice: return "Home Electricity Price"
        case .evPublicEnergyPrice: return "Public Fast Charging Price"
        case .evHomeChargingRatio: return "Home Charging Ratio"
        case .annualDriving: return "Annual Driving Distance"
        case .minutesPerStop: return "Minutes per Gas Stop"
        case .tankRange: return "Tank Range"
        case .iceMaintenanceHrs: return "ICE Maintenance Hrs/Year"
        case .evMaintenanceHrs: return "EV Maintenance Hrs/Year"
        case .evFastChargingMinutes: return "Fast Charging Duration"
        case .resultsTitle: return "Results"
        case .moneySaved: return "Annual Fuel & Maintenance Savings"
        case .timeSaved: return "Time Saved at Gas Stations"
        case .lessThanIce: return "less spending"
        case .hours: return "hours"
        case .days: return "days"
        case .lostAtStations: return "Lost at gas stations & repair shops"
        case .costComparison: return "Cost Comparison"
        case .fuelEnergy: return "Fuel / Energy"
        case .maintenance: return "Maintenance"
        case .timeLost: return "Time Lost"
        case .showDetails: return "Show Details"
        case .hideDetails: return "Hide Details"
        case .startOver: return "Start Over"
        case .detailedBreakdown: return "Detailed Breakdown"
        case .iceFuelCost: return "Fuel Cost"
        case .evEnergyCost: return "Energy Cost"
        case .iceMaintenance: return "ICE Maintenance"
        case .evMaintenance: return "EV Maintenance"
        case .gasStationVisits: return "Gas Station Visits"
        case .evHomeCharging: return "Home Charging"
        case .iceShopTime: return "Repair Shop Time"
        case .evServiceTime: return "EV Service Time"
        case .costPerKm: return "Cost per km"
        case .iceTotal: return "ICE Total"
        case .evTotal: return "EV Total"
        case .consumed: return "consumed"
        case .visits: return "visits"
        case .plugUnplug: return "~2 min/week plug/unplug"
        case .perYear: return "/year"
        case .settings: return "Settings"
        case .language: return "Language"
        case .about: return "About"
        case .version: return "Version"
        case .lPer100km: return "L/100km"
        case .kwhPer100km: return "kWh/100km"
        case .tlPerLiter: return "₺/L"
        case .tlPerKwh: return "₺/kWh"
        case .tlPerYear: return "₺/year"
        case .kmPerYear: return "km/year"
        case .minutes: return "min"
        case .km: return "km"
        case .hrs: return "hrs"
        case .ownershipAndUsage: return "Ownership Duration & Usage"
        case .carOwnership: return "Car Ownership"
        case .yearsUnit: return "Years"
        case .carValue: return "Car Value"
        case .annualDepreciation: return "Annual Depreciation"
        case .annualTax: return "Annual Tax"
        case .insuranceAndCasco: return "Insurance"
        case .homeChargerInstallCost: return "Home Charger Install"
        case .operatingCostOnly: return "Operating Cost Only"
        case .includeCarPrice: return "Include Car Price"
        case .totalEvSavings: return "Total EV Savings"
        case .totalIceAdvantage: return "Total ICE Advantage"
        case .annualAverageDiff: return "Annual avg. diff: "
        case .evolveAnalysisTitle: return "EVolve Analysis"
        case .includeCarPriceContext: return "When car price and depreciation are included"
        case .operatingCostContext: return "When only operating costs are considered"
        case .yourProfit: return "Your Profit"
        case .yourCost: return "Your Cost"
        case .netPrefix: return "Net "
        case .tax: return "Tax"
        case .insurance: return "Insurance"
        case .carPriceAndDepreciation: return "Car Price/Depreciation"
        case .homeChargerInstallBreakdown: return "Home Charger (Install)"
        case .total: return "Total"
        case .loadingText1: return "EVolve is driving miles for you"
        case .loadingText2: return "Calculating depreciation and charging times"
        case .loadingText3: return "EVolve is charging your car"
        case .loadingText4: return "Analyzing savings data"
        case .loadingText5: return "Preparing long-term results"
        case .scenarioSummary: return "{years}-Year Scenario • {km} km Total"
        case .savingsTextEv: return "will save you a total of ₺{total}, averaging ₺{annual} per year"
        case .savingsTextIce: return "will cost you ₺{total} more"

        case .ifYouChoose: return "if you choose"
        case .insteadOf: return "instead of"
        case .inYearsOfScenario: return "in a {years}-year usage scenario"

        case .decisionCenterTab: return "Decision Center"
        case .detailedAnalysisTab: return "Detailed Analysis"
        case .suitabilityScore: return "Suitability Score"
        case .evIsFavorable: return "EV is Favorable"
        case .iceIsFavorable: return "ICE is Favorable"
        case .breakEvenSummary: return "Based on your usage, an EV is more advantageous. The higher upfront cost is offset by operating savings in approximately {years} years."
        case .immediateSavingsSummary: return "An EV provides immediate savings, including the purchase cost."
        case .decisionInsights: return "Reasons & Insights"
        case .whatIfSimulator: return "What If Simulator"
        case .annualKmTitle: return "Annual Mileage"
        case .yearsOfOwnershipTitle: return "Ownership Years"
        case .homeChargeRatioTitle: return "Home Charge Ratio"
        case .gasPriceTitle: return "Gas Price (Liter)"
        case .insightHighHomeCharge: return "A high home charging ratio makes the EV highly financially advantageous."
        case .insightLowHomeCharge: return "Relying heavily on public fast charging reduces the EV's fuel savings."
        case .insightHighMileage: return "High annual mileage allows the EV to offset its price difference much faster."
        case .insightFastBreakEven: return "You amortize the purchase price difference in less than 3 years."
        case .insightSlowBreakEven: return "It takes over 8 years to amortize the price difference. ROI is low."
        case .insightTimeSaved: return "Charging an EV at home saves you long hours at the gas station and service."
        case .scenarioComparisonTab: return "Scenarios"
        case .monthlyBudgetTitle: return "Monthly Budget Scenarios"
        case .monthlyBudgetSubtitle: return "See the net amount out of your pocket monthly in different scenarios."
        case .scenarioCurrentTitle: return "Current Usage"
        case .scenarioCurrentSubtitle: return "%@ km/year, %%%@ home charging"
        case .scenarioPublicTitle: return "Public Charging Only"
        case .scenarioPublicSubtitle: return "Assuming you have no home charging option"
        case .scenarioHighMileageTitle: return "High Mileage (+50%)"
        case .scenarioHighMileageSubtitle: return "If you drive %@ km/year"
        case .monthlyDiff: return "Monthly Diff"
        case .smartDecisionSummary: return "Smart Decision Summary"
        case .publicChargingProfit: return "Even with public charging only, you save ₺%@ monthly. With high mileage, this goes up to ₺%@."
        case .publicChargingLoss: return "Public charging increases costs significantly (Monthly loss: ₺%@). Home charging is essential."
        case .publicChargingWarning: return "ICE is more advantageous with fast charging prices"
        case .savedToGarage: return "Saved to Garage"
        case .chargingPlanTab: return "Charging Plan"
        case .chargingPlanTitle: return "Charging Planner"
        case .chargingPlanSubtitle: return "Your charging routine and costs based on your weekly usage."
        case .weeklyProfile: return "Weekly Driving"
        case .week: return "week"
        case .weeklyProfileDesc: return "Based on your annual usage, you drive an average of %@ km per week."
        case .chargingFrequency: return "Charging Frequency"
        case .lessThanOnce: return "Less than once a week"
        case .timesAWeek: return "%@ times a week"
        case .estimatedRangeText: return "Estimated range on full charge: %@ km"
        case .weeklyCostComparison: return "Weekly Energy Cost"
        case .homeCharging: return "Home Charging"
        case .publicCharging: return "Public Charging (DC)"
        case .iceCost: return "Gasoline/Diesel"
        case .myGarage: return "My Garage"
        case .garageEmpty: return "Your garage is empty."
        case .monthlyBudgetTab: return "Monthly Budget"
        case .monthlyFuel: return "Energy / Fuel"
        case .monthlyMaintenance: return "Maintenance"
        case .monthlyTax: return "Tax"
        case .monthlyInsurance: return "Insurance"
        case .monthlyDepreciation: return "Depreciation"




        }
    }
    
    
    private func french(_ key: L10nKey) -> String {
        switch key {
        case .appTagline: return "Calculez le coût réel"
        case .selectionTitle: return "Choisissez vos Voitures"
        case .selectionSubtitle: return "Sélectionnez les véhicules à comparer"
        case .yourCar: return "Votre Véhicule Actuel"
        case .yourCarDesc: return "La voiture que vous conduisez"
        case .evAlternative: return "Alternative EV"
        case .evAlternativeDesc: return "L'électrique que vous auriez voulu"
        case .selectBrand: return "Choisir la Marque"
        case .selectModel: return "Choisir le Modèle"
        case .selectVariant: return "Choisir la Variante"
        case .searchPlaceholder: return "Rechercher..."
        case .continueButton: return "Continuer"
        case .doors: return "portes"
        case .hp: return "ch"
        case .automatic: return "Auto"
        case .manual: return "Manuelle"
        case .mileageTitle: return "Kilométrage Annuel"
        case .mileageSubtitle: return "Combien de km parcourez-vous par an ?"
        case .mileagePlaceholder: return "15 000"
        case .quickSelect: return "Sélection Rapide"
        case .customizeParams: return "Personnaliser les Paramètres"
        case .customizeParamsDesc: return "Remplacez les données d'usine par vos données réelles"
        case .calculateButton: return "Calculer le Coût d'Opportunité"
        case .stepOf(let c, let t): return "Étape \(c) sur \(t)"
        case .back: return "Retour"
        case .current: return "Actuel"
        case .alternative: return "Alternatif"
        case .paramsTitle: return "Paramètres"
        case .paramsDone: return "Terminé"
        case .paramsReset: return "Réinitialiser aux Valeurs d'Usine"
        case .iceVehicle: return "Véhicule Thermique"
        case .evVehicle: return "Véhicule Électrique"
        case .timeFactors: return "Facteurs de Temps"
        case .fuelConsumption: return "Consommation de Carburant"
        case .fuelPrice: return "Prix du Carburant"
        case .annualMaintenance: return "Entretien Annuel"
        case .energyConsumption: return "Consommation d'Énergie"
        case .electricityPrice: return "Prix de l'Électricité"
        case .evHomeEnergyPrice: return "Prix de l'Électricité à Domicile"
        case .evPublicEnergyPrice: return "Prix Charge Rapide Publique"
        case .evHomeChargingRatio: return "Ratio de Charge à Domicile"
        case .annualDriving: return "Distance Annuelle"
        case .minutesPerStop: return "Minutes par Arrêt"
        case .tankRange: return "Autonomie du Réservoir"
        case .iceMaintenanceHrs: return "Heures d'Entretien/An"
        case .evMaintenanceHrs: return "Heures d'Entretien EV/An"
        case .evFastChargingMinutes: return "Durée de Charge Rapide"
        case .resultsTitle: return "Résultats"
        case .moneySaved: return "Économies Annuelles (Carburant & Entretien)"
        case .timeSaved: return "Temps Économisé aux Stations"
        case .lessThanIce: return "de dépenses en moins"
        case .hours: return "heures"
        case .days: return "jours"
        case .lostAtStations: return "Perdus aux stations et chez les mécaniciens"
        case .costComparison: return "Comparaison des Coûts"
        case .fuelEnergy: return "Carburant / Énergie"
        case .maintenance: return "Entretien"
        case .timeLost: return "Temps Perdu"
        case .showDetails: return "Afficher les Détails"
        case .hideDetails: return "Masquer les Détails"
        case .startOver: return "Recommencer"
        case .detailedBreakdown: return "Détail Complet"
        case .iceFuelCost: return "Coût du Carburant"
        case .evEnergyCost: return "Coût de l'Énergie"
        case .iceMaintenance: return "Entretien Thermique"
        case .evMaintenance: return "Entretien EV"
        case .gasStationVisits: return "Visites à la Station"
        case .evHomeCharging: return "Charge à Domicile"
        case .iceShopTime: return "Temps au Garage"
        case .evServiceTime: return "Temps de Service EV"
        case .costPerKm: return "Coût par km"
        case .iceTotal: return "Total Thermique"
        case .evTotal: return "Total EV"
        case .consumed: return "consommé"
        case .visits: return "visites"
        case .plugUnplug: return "~2 min/sem brancher/débrancher"
        case .perYear: return "/an"
        case .settings: return "Réglages"
        case .language: return "Langue"
        case .about: return "À Propos"
        case .version: return "Version"
        case .lPer100km: return "L/100km"
        case .kwhPer100km: return "kWh/100km"
        case .tlPerLiter: return "₺/L"
        case .tlPerKwh: return "₺/kWh"
        case .tlPerYear: return "₺/an"
        case .kmPerYear: return "km/an"
        case .minutes: return "min"
        case .km: return "km"
        case .hrs: return "h"
        case .ownershipAndUsage: return "Ownership Duration & Usage"
        case .carOwnership: return "Car Ownership"
        case .yearsUnit: return "Years"
        case .carValue: return "Car Value"
        case .annualDepreciation: return "Annual Depreciation"
        case .annualTax: return "Annual Tax"
        case .insuranceAndCasco: return "Insurance"
        case .homeChargerInstallCost: return "Home Charger Install"
        case .operatingCostOnly: return "Operating Cost Only"
        case .includeCarPrice: return "Include Car Price"
        case .totalEvSavings: return "Total EV Savings"
        case .totalIceAdvantage: return "Total ICE Advantage"
        case .annualAverageDiff: return "Annual avg. diff: "
        case .evolveAnalysisTitle: return "EVolve Analysis"
        case .includeCarPriceContext: return "When car price and depreciation are included"
        case .operatingCostContext: return "When only operating costs are considered"
        case .yourProfit: return "Your Profit"
        case .yourCost: return "Your Cost"
        case .netPrefix: return "Net "
        case .tax: return "Tax"
        case .insurance: return "Insurance"
        case .carPriceAndDepreciation: return "Car Price/Depreciation"
        case .homeChargerInstallBreakdown: return "Home Charger (Install)"
        case .total: return "Total"
        case .loadingText1: return "EVolve is driving miles for you"
        case .loadingText2: return "Calculating depreciation and charging times"
        case .loadingText3: return "EVolve is charging your car"
        case .loadingText4: return "Analyzing savings data"
        case .loadingText5: return "Preparing long-term results"
        case .scenarioSummary: return "{years}-Year Scenario • {km} km Total"
        case .savingsTextEv: return "will save you a total of ₺{total}, averaging ₺{annual} per year"
        case .savingsTextIce: return "will cost you ₺{total} more"

        case .ifYouChoose: return "si vous choisissez"
        case .insteadOf: return "au lieu de"
        case .inYearsOfScenario: return "dans un scénario d'utilisation de {years} ans"

        case .decisionCenterTab: return "Decision Center"
        case .detailedAnalysisTab: return "Detailed Analysis"
        case .suitabilityScore: return "Suitability Score"
        case .evIsFavorable: return "EV is Favorable"
        case .iceIsFavorable: return "ICE is Favorable"
        case .breakEvenSummary: return "Based on your usage, an EV is more advantageous. The higher upfront cost is offset by operating savings in approximately {years} years."
        case .immediateSavingsSummary: return "An EV provides immediate savings, including the purchase cost."
        case .decisionInsights: return "Reasons & Insights"
        case .whatIfSimulator: return "What If Simulator"
        case .annualKmTitle: return "Annual Mileage"
        case .yearsOfOwnershipTitle: return "Ownership Years"
        case .homeChargeRatioTitle: return "Home Charge Ratio"
        case .gasPriceTitle: return "Gas Price (Liter)"
        case .insightHighHomeCharge: return "A high home charging ratio makes the EV highly financially advantageous."
        case .insightLowHomeCharge: return "Relying heavily on public fast charging reduces the EV's fuel savings."
        case .insightHighMileage: return "High annual mileage allows the EV to offset its price difference much faster."
        case .insightFastBreakEven: return "You amortize the purchase price difference in less than 3 years."
        case .insightSlowBreakEven: return "It takes over 8 years to amortize the price difference. ROI is low."
        case .insightTimeSaved: return "Charging an EV at home saves you long hours at the gas station and service."
        case .scenarioComparisonTab: return "Scenarios"
        case .monthlyBudgetTitle: return "Monthly Budget Scenarios"
        case .monthlyBudgetSubtitle: return "See the net amount out of your pocket monthly in different scenarios."
        case .scenarioCurrentTitle: return "Current Usage"
        case .scenarioCurrentSubtitle: return "%@ km/year, %%%@ home charging"
        case .scenarioPublicTitle: return "Public Charging Only"
        case .scenarioPublicSubtitle: return "Assuming you have no home charging option"
        case .scenarioHighMileageTitle: return "High Mileage (+50%)"
        case .scenarioHighMileageSubtitle: return "If you drive %@ km/year"
        case .monthlyDiff: return "Monthly Diff"
        case .smartDecisionSummary: return "Smart Decision Summary"
        case .publicChargingProfit: return "Even with public charging only, you save ₺%@ monthly. With high mileage, this goes up to ₺%@."
        case .publicChargingLoss: return "Public charging increases costs significantly (Monthly loss: ₺%@). Home charging is essential."
        case .publicChargingWarning: return "ICE is more advantageous with fast charging prices"
        case .savedToGarage: return "Saved to Garage"
        case .chargingPlanTab: return "Charging Plan"
        case .chargingPlanTitle: return "Charging Planner"
        case .chargingPlanSubtitle: return "Your charging routine and costs based on your weekly usage."
        case .weeklyProfile: return "Weekly Driving"
        case .week: return "week"
        case .weeklyProfileDesc: return "Based on your annual usage, you drive an average of %@ km per week."
        case .chargingFrequency: return "Charging Frequency"
        case .lessThanOnce: return "Less than once a week"
        case .timesAWeek: return "%@ times a week"
        case .estimatedRangeText: return "Estimated range on full charge: %@ km"
        case .weeklyCostComparison: return "Weekly Energy Cost"
        case .homeCharging: return "Home Charging"
        case .publicCharging: return "Public Charging (DC)"
        case .iceCost: return "Gasoline/Diesel"
        case .myGarage: return "My Garage"
        case .garageEmpty: return "Your garage is empty."
        case .monthlyBudgetTab: return "Monthly Budget"
        case .monthlyFuel: return "Energy / Fuel"
        case .monthlyMaintenance: return "Maintenance"
        case .monthlyTax: return "Tax"
        case .monthlyInsurance: return "Insurance"
        case .monthlyDepreciation: return "Depreciation"




        }
    }
    
    
    private func spanish(_ key: L10nKey) -> String {
        switch key {
        case .appTagline: return "Calcula el coste real"
        case .selectionTitle: return "Elige tus Coches"
        case .selectionSubtitle: return "Selecciona los vehículos que quieres comparar"
        case .yourCar: return "Tu Coche Actual"
        case .yourCarDesc: return "El coche que conduces ahora"
        case .evAlternative: return "Alternativa EV"
        case .evAlternativeDesc: return "El eléctrico que desearías tener"
        case .selectBrand: return "Elegir Marca"
        case .selectModel: return "Elegir Modelo"
        case .selectVariant: return "Elegir Variante"
        case .searchPlaceholder: return "Buscar..."
        case .continueButton: return "Continuar"
        case .doors: return "puertas"
        case .hp: return "cv"
        case .automatic: return "Auto"
        case .manual: return "Manual"
        case .mileageTitle: return "Kilometraje Anual"
        case .mileageSubtitle: return "¿Cuántos km conduces al año?"
        case .mileagePlaceholder: return "15.000"
        case .quickSelect: return "Selección Rápida"
        case .customizeParams: return "Personalizar Parámetros"
        case .customizeParamsDesc: return "Reemplaza los datos de fábrica con tus datos reales"
        case .calculateButton: return "Calcular Coste de Oportunidad"
        case .stepOf(let c, let t): return "Paso \(c) de \(t)"
        case .back: return "Atrás"
        case .current: return "Actual"
        case .alternative: return "Alternativa"
        case .paramsTitle: return "Parámetros"
        case .paramsDone: return "Hecho"
        case .paramsReset: return "Restablecer Valores de Fábrica"
        case .iceVehicle: return "Vehículo de Combustión"
        case .evVehicle: return "Vehículo Eléctrico"
        case .timeFactors: return "Factores de Tiempo"
        case .fuelConsumption: return "Consumo de Combustible"
        case .fuelPrice: return "Precio del Combustible"
        case .annualMaintenance: return "Mantenimiento Anual"
        case .energyConsumption: return "Consumo de Energía"
        case .electricityPrice: return "Precio de Electricidad"
        case .evHomeEnergyPrice: return "Precio Eléctrico en Casa"
        case .evPublicEnergyPrice: return "Precio Carga Rápida Pública"
        case .evHomeChargingRatio: return "Ratio de Carga en Casa"
        case .annualDriving: return "Distancia Anual"
        case .minutesPerStop: return "Minutos por Parada"
        case .tankRange: return "Autonomía del Depósito"
        case .iceMaintenanceHrs: return "Horas Mantenimiento/Año"
        case .evMaintenanceHrs: return "Horas Mantenimiento EV/Año"
        case .evFastChargingMinutes: return "Duración de Carga Rápida"
        case .resultsTitle: return "Resultados"
        case .moneySaved: return "Ahorro Anual de Combustible y Mantenimiento"
        case .timeSaved: return "Tiempo Ahorrado en Gasolineras"
        case .lessThanIce: return "menos gasto"
        case .hours: return "horas"
        case .days: return "días"
        case .lostAtStations: return "Perdidos en gasolineras y talleres"
        case .costComparison: return "Comparación de Costes"
        case .fuelEnergy: return "Combustible / Energía"
        case .maintenance: return "Mantenimiento"
        case .timeLost: return "Tiempo Perdido"
        case .showDetails: return "Mostrar Detalles"
        case .hideDetails: return "Ocultar Detalles"
        case .startOver: return "Empezar de Nuevo"
        case .detailedBreakdown: return "Desglose Detallado"
        case .iceFuelCost: return "Coste de Combustible"
        case .evEnergyCost: return "Coste de Energía"
        case .iceMaintenance: return "Mantenimiento Combustión"
        case .evMaintenance: return "Mantenimiento EV"
        case .gasStationVisits: return "Visitas a Gasolinera"
        case .evHomeCharging: return "Carga en Casa"
        case .iceShopTime: return "Tiempo en Taller"
        case .evServiceTime: return "Tiempo Servicio EV"
        case .costPerKm: return "Coste por km"
        case .iceTotal: return "Total Combustión"
        case .evTotal: return "Total EV"
        case .consumed: return "consumido"
        case .visits: return "visitas"
        case .plugUnplug: return "~2 min/sem enchufar/desenchufar"
        case .perYear: return "/año"
        case .settings: return "Ajustes"
        case .language: return "Idioma"
        case .about: return "Acerca de"
        case .version: return "Versión"
        case .lPer100km: return "L/100km"
        case .kwhPer100km: return "kWh/100km"
        case .tlPerLiter: return "₺/L"
        case .tlPerKwh: return "₺/kWh"
        case .tlPerYear: return "₺/año"
        case .kmPerYear: return "km/año"
        case .minutes: return "min"
        case .km: return "km"
        case .hrs: return "h"
        case .ownershipAndUsage: return "Ownership Duration & Usage"
        case .carOwnership: return "Car Ownership"
        case .yearsUnit: return "Years"
        case .carValue: return "Car Value"
        case .annualDepreciation: return "Annual Depreciation"
        case .annualTax: return "Annual Tax"
        case .insuranceAndCasco: return "Insurance"
        case .homeChargerInstallCost: return "Home Charger Install"
        case .operatingCostOnly: return "Operating Cost Only"
        case .includeCarPrice: return "Include Car Price"
        case .totalEvSavings: return "Total EV Savings"
        case .totalIceAdvantage: return "Total ICE Advantage"
        case .annualAverageDiff: return "Annual avg. diff: "
        case .evolveAnalysisTitle: return "EVolve Analysis"
        case .includeCarPriceContext: return "When car price and depreciation are included"
        case .operatingCostContext: return "When only operating costs are considered"
        case .yourProfit: return "Your Profit"
        case .yourCost: return "Your Cost"
        case .netPrefix: return "Net "
        case .tax: return "Tax"
        case .insurance: return "Insurance"
        case .carPriceAndDepreciation: return "Car Price/Depreciation"
        case .homeChargerInstallBreakdown: return "Home Charger (Install)"
        case .total: return "Total"
        case .loadingText1: return "EVolve is driving miles for you"
        case .loadingText2: return "Calculating depreciation and charging times"
        case .loadingText3: return "EVolve is charging your car"
        case .loadingText4: return "Analyzing savings data"
        case .loadingText5: return "Preparing long-term results"
        case .scenarioSummary: return "{years}-Year Scenario • {km} km Total"
        case .savingsTextEv: return "will save you a total of ₺{total}, averaging ₺{annual} per year"
        case .savingsTextIce: return "will cost you ₺{total} more"

        case .ifYouChoose: return "si eliges"
        case .insteadOf: return "en lugar de"
        case .inYearsOfScenario: return "en un escenario de uso de {years} años"

        case .decisionCenterTab: return "Decision Center"
        case .detailedAnalysisTab: return "Detailed Analysis"
        case .suitabilityScore: return "Suitability Score"
        case .evIsFavorable: return "EV is Favorable"
        case .iceIsFavorable: return "ICE is Favorable"
        case .breakEvenSummary: return "Based on your usage, an EV is more advantageous. The higher upfront cost is offset by operating savings in approximately {years} years."
        case .immediateSavingsSummary: return "An EV provides immediate savings, including the purchase cost."
        case .decisionInsights: return "Reasons & Insights"
        case .whatIfSimulator: return "What If Simulator"
        case .annualKmTitle: return "Annual Mileage"
        case .yearsOfOwnershipTitle: return "Ownership Years"
        case .homeChargeRatioTitle: return "Home Charge Ratio"
        case .gasPriceTitle: return "Gas Price (Liter)"
        case .insightHighHomeCharge: return "A high home charging ratio makes the EV highly financially advantageous."
        case .insightLowHomeCharge: return "Relying heavily on public fast charging reduces the EV's fuel savings."
        case .insightHighMileage: return "High annual mileage allows the EV to offset its price difference much faster."
        case .insightFastBreakEven: return "You amortize the purchase price difference in less than 3 years."
        case .insightSlowBreakEven: return "It takes over 8 years to amortize the price difference. ROI is low."
        case .insightTimeSaved: return "Charging an EV at home saves you long hours at the gas station and service."
        case .scenarioComparisonTab: return "Scenarios"
        case .monthlyBudgetTitle: return "Monthly Budget Scenarios"
        case .monthlyBudgetSubtitle: return "See the net amount out of your pocket monthly in different scenarios."
        case .scenarioCurrentTitle: return "Current Usage"
        case .scenarioCurrentSubtitle: return "%@ km/year, %%%@ home charging"
        case .scenarioPublicTitle: return "Public Charging Only"
        case .scenarioPublicSubtitle: return "Assuming you have no home charging option"
        case .scenarioHighMileageTitle: return "High Mileage (+50%)"
        case .scenarioHighMileageSubtitle: return "If you drive %@ km/year"
        case .monthlyDiff: return "Monthly Diff"
        case .smartDecisionSummary: return "Smart Decision Summary"
        case .publicChargingProfit: return "Even with public charging only, you save ₺%@ monthly. With high mileage, this goes up to ₺%@."
        case .publicChargingLoss: return "Public charging increases costs significantly (Monthly loss: ₺%@). Home charging is essential."
        case .publicChargingWarning: return "ICE is more advantageous with fast charging prices"
        case .savedToGarage: return "Saved to Garage"
        case .chargingPlanTab: return "Charging Plan"
        case .chargingPlanTitle: return "Charging Planner"
        case .chargingPlanSubtitle: return "Your charging routine and costs based on your weekly usage."
        case .weeklyProfile: return "Weekly Driving"
        case .week: return "week"
        case .weeklyProfileDesc: return "Based on your annual usage, you drive an average of %@ km per week."
        case .chargingFrequency: return "Charging Frequency"
        case .lessThanOnce: return "Less than once a week"
        case .timesAWeek: return "%@ times a week"
        case .estimatedRangeText: return "Estimated range on full charge: %@ km"
        case .weeklyCostComparison: return "Weekly Energy Cost"
        case .homeCharging: return "Home Charging"
        case .publicCharging: return "Public Charging (DC)"
        case .iceCost: return "Gasoline/Diesel"
        case .myGarage: return "My Garage"
        case .garageEmpty: return "Your garage is empty."
        case .monthlyBudgetTab: return "Monthly Budget"
        case .monthlyFuel: return "Energy / Fuel"
        case .monthlyMaintenance: return "Maintenance"
        case .monthlyTax: return "Tax"
        case .monthlyInsurance: return "Insurance"
        case .monthlyDepreciation: return "Depreciation"




        }
    }
}
