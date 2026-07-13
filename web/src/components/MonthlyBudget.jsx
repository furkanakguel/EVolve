import React from 'react';
import { Fuel, Wrench, Receipt, Shield, TrendingDown } from 'lucide-react';
import { useCalculation } from '../store/CalculationStore';
import { useI18n } from '../store/I18nContext';
import './MonthlyBudget.css';

const MonthlyBudget = ({ lang }) => {
  const { result, parameters } = useCalculation();
  const { t } = useI18n();

  if (!result || !parameters) return null;

  const years = result.yearsOfOwnership;
  
  const evMonthly = result.evOperatingCost / years / 12;
  const iceMonthly = result.iceOperatingCost / years / 12;
  const savings = iceMonthly - evMonthly;
  
  const isProfit = savings > 0;

  const getRow = (title, icon, iceCost, evCost, colorClass) => {
    return (
      <div className="budget-row">
        <div className="budget-row-header">
          <div className={`budget-icon ${colorClass}`}>
            {icon}
          </div>
          <div className="budget-row-title">{title}</div>
        </div>
        
        <div className="budget-row-values">
          <div className="budget-value-box">
            <span className="budget-value-label">ICE</span>
            <span className="budget-value-amount negative">₺{Math.round(iceCost).toLocaleString('tr-TR')}</span>
          </div>
          <div className="budget-value-box">
            <span className="budget-value-label">EV</span>
            <span className="budget-value-amount positive">₺{Math.round(evCost).toLocaleString('tr-TR')}</span>
          </div>
        </div>
      </div>
    );
  };

  return (
    <div className="monthly-budget-container fade-in">
      <div className="scenario-header">
        <h2>{t('monthlyBudgetTitle')}</h2>
        <p>{t('monthlyBudgetSubtitle')}</p>
      </div>

      <div className={`monthly-highlight-card ${isProfit ? 'profit' : 'loss'}`}>
        <div className="highlight-label">{t('monthlyDiff').toUpperCase()}</div>
        <div className="highlight-amount">₺{Math.round(Math.abs(savings)).toLocaleString('tr-TR')}</div>
        <div className="highlight-desc">
          {isProfit ? (lang === 'tr' ? 'Aylık Net Tasarrufunuz' : 'Monthly Net Savings') : (lang === 'tr' ? 'Aylık Net Zararınız' : 'Monthly Net Loss')}
        </div>
      </div>

      <div className="budget-breakdown-card">
        {getRow(t('monthlyFuel'), <Fuel size={20} />, result.iceFuelCost / years / 12, result.evEnergyCost / years / 12, "color-orange")}
        <div className="budget-divider" />
        {getRow(t('monthlyMaintenance'), <Wrench size={20} />, result.iceMaintenanceCost / years / 12, result.evMaintenanceCost / years / 12, "color-gray")}
        <div className="budget-divider" />
        {getRow(t('monthlyTax'), <Receipt size={20} />, result.iceTaxCost / years / 12, result.evTaxCost / years / 12, "color-blue")}
        <div className="budget-divider" />
        {getRow(t('monthlyInsurance'), <Shield size={20} />, result.iceInsuranceCost / years / 12, result.evInsuranceCost / years / 12, "color-purple")}
        <div className="budget-divider" />
        {getRow(t('monthlyDepreciation'), <TrendingDown size={20} />, result.iceDepreciationCost / years / 12, result.evDepreciationCost / years / 12, "color-red")}
      </div>
    </div>
  );
};

export default MonthlyBudget;
