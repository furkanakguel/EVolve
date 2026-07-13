import React from 'react';
import { useCalculation } from '../store/CalculationStore';
import { useI18n } from '../store/I18nContext';
import { BatteryCharging, Route, Zap, Info } from 'lucide-react';
import './ChargingPlanner.css';

export function ChargingPlanner() {
  const { result, parameters } = useCalculation();
  const { t } = useI18n();

  if (!result || !parameters) return null;

  const weeklyDistance = parameters.annualDrivingDistance / 52;
  const estimatedBatteryCapacity = 65.0; 
  const estimatedRange = (estimatedBatteryCapacity / parameters.evConsumption) * 100.0;
  const chargesPerWeek = weeklyDistance / estimatedRange;
  
  const weeklyHomeCost = (weeklyDistance / 100.0) * parameters.evConsumption * parameters.evHomeEnergyPrice;
  const weeklyPublicCost = (weeklyDistance / 100.0) * parameters.evConsumption * parameters.evPublicEnergyPrice;
  const weeklyIceCost = (weeklyDistance / 100.0) * parameters.iceConsumption * parameters.iceFuelPrice;

  return (
    <div className="charging-planner-container fade-in">
      <div className="scenario-header">
        <h2>{t('chargingPlanTitle')}</h2>
        <p>{t('chargingPlanSubtitle')}</p>
      </div>

      <div className="planner-grid">
        
        {/* Weekly Profile Card */}
        <div className="planner-card premium-dark-card">
          <div className="planner-card-header">
            <div className="planner-icon-wrapper blue-glow">
              <Route size={24} color="currentColor" />
            </div>
            <div className="planner-titles">
              <span className="planner-subtitle">{t('weeklyProfile').toUpperCase()}</span>
              <div className="planner-main-val">
                <span className="big-num">{weeklyDistance.toFixed(0)}</span>
                <span className="small-text">km / {t('week')}</span>
              </div>
            </div>
          </div>
          
          <div className="planner-info-box">
            <Info size={16} color="var(--ds-text-secondary)" />
            <span>{t('weeklyProfileDesc').replace('%@', weeklyDistance.toFixed(0))}</span>
          </div>
        </div>

        {/* Charging Frequency Card */}
        <div className="planner-card premium-dark-card">
          <div className="planner-card-header">
            <div className="planner-icon-wrapper green-glow">
              <BatteryCharging size={24} color="currentColor" />
            </div>
            <div className="planner-titles">
              <span className="planner-subtitle">{t('chargingFrequency').toUpperCase()}</span>
              <div className="planner-main-val">
                <span className="big-num-accent">
                  {chargesPerWeek < 1 ? t('lessThanOnce') : t('timesAWeek').replace('%@', chargesPerWeek.toFixed(1))}
                </span>
              </div>
            </div>
          </div>
          
          <div className="planner-info-box">
            <Info size={16} color="var(--ds-text-secondary)" />
            <span>{t('estimatedRangeText').replace('%@', estimatedRange.toFixed(0))}</span>
          </div>
        </div>

        {/* Weekly Costs Comparison */}
        <div className="planner-card premium-dark-card">
          <div className="cost-header">
            <Zap size={22} color="#ff9900" />
            <h3>{t('weeklyCostComparison')}</h3>
          </div>

          <div className="cost-bars-wrapper">
            <div className="cost-bar-row">
              <div className="cost-bar-labels">
                <span className="cost-label">{t('homeCharging')}</span>
                <span className="cost-value positive">₺{weeklyHomeCost.toFixed(0)}</span>
              </div>
              <div className="cost-bar-track">
                <div className="cost-bar-fill fill-green" style={{ width: `${Math.min(100, (weeklyHomeCost / weeklyIceCost) * 100)}%` }} />
              </div>
            </div>

            <div className="cost-bar-row">
              <div className="cost-bar-labels">
                <span className="cost-label">{t('publicCharging')}</span>
                <span className="cost-value warning">₺{weeklyPublicCost.toFixed(0)}</span>
              </div>
              <div className="cost-bar-track">
                <div className="cost-bar-fill fill-orange" style={{ width: `${Math.min(100, (weeklyPublicCost / weeklyIceCost) * 100)}%` }} />
              </div>
            </div>

            <div className="cost-bar-row">
              <div className="cost-bar-labels">
                <span className="cost-label">{t('iceCost')} (ICE)</span>
                <span className="cost-value negative">₺{weeklyIceCost.toFixed(0)}</span>
              </div>
              <div className="cost-bar-track">
                <div className="cost-bar-fill fill-red" style={{ width: '100%' }} />
              </div>
            </div>
          </div>
        </div>

      </div>
    </div>
  );
}
