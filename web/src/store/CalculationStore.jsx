import React, { createContext, useContext, useState } from 'react';

const CalculationContext = createContext();

export function CalculationProvider({ children }) {
  const [selectedICE, setSelectedICE] = useState(null);
  const [selectedEV, setSelectedEV] = useState(null);



  const [parameters, setParameters] = useState({
    yearsOfOwnership: 5.0,
    annualDrivingDistance: 20000,
    iceConsumption: 7.0,
    iceFuelPrice: 44.50,
    iceAnnualMaintenance: 18000,
    iceAnnualTax: 7000,
    iceAnnualInsurance: 35000,
    iceDepreciationRate: 5.0,
    iceBasePrice: 1500000,
    evConsumption: 15.0,
    evHomeEnergyPrice: 2.50,
    evPublicEnergyPrice: 10.0,
    evHomeChargingRatio: 80.0,
    evAnnualMaintenance: 5000,
    evAnnualTax: 3000,
    evAnnualInsurance: 40000,
    evDepreciationRate: 8.0,
    evBasePrice: 1800000,
    evHomeChargerInstallCost: 35000,
    minutesPerGasStop: 12,
    iceTankRange: 700,
    iceMaintenanceHoursPerYear: 16,
    evMaintenanceHoursPerYear: 3,
    evFastChargingMinutes: 30.0
  });

  const [result, setResult] = useState(null);

  const updateParameter = (key, value) => {
    setParameters(prev => {
      const newParams = { ...prev, [key]: value };
      
      if (result) {
        setTimeout(() => calculateResults(newParams), 0);
      }
      return newParams;
    });
  };

  const setDefaultParameters = (ice, ev) => {
    const estimatedTankRange = (50.0 / ice.factoryConsumption) * 100.0;
    const iceInsurance = ice.basePrice * 0.025;
    const evInsurance = ev.basePrice * 0.025;

    setParameters({
      yearsOfOwnership: 5.0,
      annualDrivingDistance: 20000,
      iceConsumption: ice.factoryConsumption,
      iceFuelPrice: ice.defaultEnergyPrice,
      iceAnnualMaintenance: ice.avgAnnualMaintenance,
      iceAnnualTax: ice.annualTax,
      iceAnnualInsurance: iceInsurance,
      iceDepreciationRate: 5.0,
      iceBasePrice: ice.basePrice,
      evConsumption: ev.factoryConsumption,
      evHomeEnergyPrice: 2.50,
      evPublicEnergyPrice: 10.0,
      evHomeChargingRatio: 80.0,
      evAnnualMaintenance: ev.avgAnnualMaintenance,
      evAnnualTax: ev.annualTax,
      evAnnualInsurance: evInsurance,
      evDepreciationRate: 8.0,
      evBasePrice: ev.basePrice,
      evHomeChargerInstallCost: 35000,
      minutesPerGasStop: 12,
      iceTankRange: estimatedTankRange,
      iceMaintenanceHoursPerYear: 16,
      evMaintenanceHoursPerYear: 3,
      evFastChargingMinutes: 30.0
    });
  };

  const getHypotheticalResult = (paramsToUse) => {
    const mileage = paramsToUse.annualDrivingDistance;
    if (mileage <= 0) return null;

    const years = paramsToUse.yearsOfOwnership;
    const totalMileage = mileage * years;

    const iceFuelCost = (totalMileage / 100.0) * paramsToUse.iceConsumption * paramsToUse.iceFuelPrice;
    
    const homeRatio = paramsToUse.evHomeChargingRatio / 100.0;
    const avgEvPrice = (paramsToUse.evHomeEnergyPrice * homeRatio) + (paramsToUse.evPublicEnergyPrice * (1.0 - homeRatio));
    const evEnergyCost = (totalMileage / 100.0) * paramsToUse.evConsumption * avgEvPrice;

    const iceMaintenanceCost = paramsToUse.iceAnnualMaintenance * years * 1.15;
    const evMaintenanceCost = paramsToUse.evAnnualMaintenance * years;

    const iceTaxCost = paramsToUse.iceAnnualTax * years;
    const evTaxCost = paramsToUse.evAnnualTax * years;

    const iceInsuranceCost = paramsToUse.iceAnnualInsurance * years;
    const evInsuranceCost = paramsToUse.evAnnualInsurance * years;

    const iceFinalValue = paramsToUse.iceBasePrice * Math.pow(1.0 - (paramsToUse.iceDepreciationRate / 100.0), years);
    const evFinalValue = paramsToUse.evBasePrice * Math.pow(1.0 - (paramsToUse.evDepreciationRate / 100.0), years);
    
    const iceDepreciationCost = paramsToUse.iceBasePrice - iceFinalValue;
    const evDepreciationCost = paramsToUse.evBasePrice - evFinalValue;

    const gasStationVisits = totalMileage / paramsToUse.iceTankRange;
    const iceRefuelingHours = (gasStationVisits * paramsToUse.minutesPerGasStop) / 60.0;
    const iceMaintenanceHours = paramsToUse.iceMaintenanceHoursPerYear * years;

    const evPublicVisits = (totalMileage * (1.0 - paramsToUse.evHomeChargingRatio / 100.0)) / 350.0;
    const evChargingHours = (evPublicVisits * paramsToUse.evFastChargingMinutes) / 60.0;
    const evMaintenanceHours = paramsToUse.evMaintenanceHoursPerYear * years;

    const iceTotalCost = iceFuelCost + iceMaintenanceCost + iceTaxCost + iceInsuranceCost + iceDepreciationCost;
    const evTotalCost = evEnergyCost + evMaintenanceCost + evTaxCost + evInsuranceCost + evDepreciationCost + paramsToUse.evHomeChargerInstallCost;
    
    const iceOperatingCost = iceFuelCost + iceMaintenanceCost + iceTaxCost + iceInsuranceCost;
    const evOperatingCost = evEnergyCost + evMaintenanceCost + evTaxCost + evInsuranceCost + paramsToUse.evHomeChargerInstallCost;

    const totalTCOSavings = iceTotalCost - evTotalCost;
    const totalOperatingSavings = iceOperatingCost - evOperatingCost;

    const iceTotalHours = iceRefuelingHours + iceMaintenanceHours;
    const evTotalHours = evChargingHours + evMaintenanceHours;
    const timeSavedHours = iceTotalHours - evTotalHours;

    const icePerKmCost = totalMileage > 0 ? iceTotalCost / totalMileage : 0;
    const evPerKmCost = totalMileage > 0 ? evTotalCost / totalMileage : 0;

    return {
      yearsOfOwnership: years,
      totalMileage,
      iceFuelCost,
      evEnergyCost,
      iceMaintenanceCost,
      evMaintenanceCost,
      iceTaxCost,
      evTaxCost,
      iceInsuranceCost,
      evInsuranceCost,
      iceDepreciationCost,
      evDepreciationCost,
      evHomeChargerCost: paramsToUse.evHomeChargerInstallCost,
      iceRefuelingHours,
      iceMaintenanceHours,
      evChargingHours,
      evMaintenanceHours,
      iceTotalCost,
      evTotalCost,
      iceOperatingCost,
      evOperatingCost,
      totalTCOSavings,
      totalOperatingSavings,
      iceTotalHours,
      evTotalHours,
      timeSavedHours,
      icePerKmCost,
      evPerKmCost
    };
  };

  const calculateResults = () => {
    const res = getHypotheticalResult(parameters);
    if (res) setResult(res);
  };



  const getSuitabilityScore = () => {
    if (!result) return 0;
    let score = 50.0;

    const savingsRatio = result.totalTCOSavings / result.iceTotalCost;
    score += Math.max(-30, Math.min(30, savingsRatio * 100));

    const homeRatio = parameters.evHomeChargingRatio;
    if (homeRatio > 50) {
      score += 15 * ((homeRatio - 50) / 50);
    } else {
      score -= 15 * ((50 - homeRatio) / 50);
    }

    const annualKm = parameters.annualDrivingDistance;
    if (annualKm > 20000) {
      score += 5;
    } else if (annualKm < 10000) {
      score -= 5;
    }

    return Math.max(0, Math.min(100, score));
  };

  const getBreakEvenYears = () => {
    const priceDiff = parameters.evBasePrice - parameters.iceBasePrice;
    if (priceDiff <= 0) return 0;
    if (!result) return null;
    
    const annualOperatingSavings = result.totalOperatingSavings / result.yearsOfOwnership;
    if (annualOperatingSavings <= 0) return null;

    return priceDiff / annualOperatingSavings;
  };

  const getDecisionInsights = () => {
    let insights = [];
    if (!result) return insights;

    if (parameters.evHomeChargingRatio >= 70) {
      insights.push({ isPositive: true, text: "Evde şarj imkanı ile maksimum tasarruf" });
    } else if (parameters.evHomeChargingRatio <= 30) {
      insights.push({ isPositive: false, text: "Düşük ev şarjı oranı tasarrufu azaltıyor" });
    }

    if (parameters.annualDrivingDistance >= 25000) {
      insights.push({ isPositive: true, text: "Yüksek kilometre, hızlı geri dönüş sağlar" });
    }

    const be = getBreakEvenYears();
    if (be !== null) {
      if (be > 0 && be <= 3) {
        insights.push({ isPositive: true, text: "Çok hızlı amortisman süresi" });
      } else if (be > 8) {
        insights.push({ isPositive: false, text: "Uzun amortisman süresi" });
      }
    }

    if (result.timeSavedHours > 10) {
      insights.push({ isPositive: true, text: "Akaryakıt ve bakım sıralarında zaman tasarrufu" });
    }

    return insights;
  };

  return (
    <CalculationContext.Provider value={{
      selectedICE,
      setSelectedICE,
      selectedEV,
      setSelectedEV,
      parameters,
      updateParameter,
      setDefaultParameters,
      result,
      calculateResults,
      getHypotheticalResult,
      getSuitabilityScore,
      getBreakEvenYears,
      getDecisionInsights
    }}>
      {children}
    </CalculationContext.Provider>
  );
}

export const useCalculation = () => useContext(CalculationContext);
