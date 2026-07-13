import React, { useState } from 'react';
import { useCalculation } from '../store/CalculationStore';
import { ChevronLeft, SlidersHorizontal } from 'lucide-react';
import { DetailedAnalysis } from './DetailedAnalysis';
import { DecisionCenter } from './DecisionCenter';
import { ScenarioComparison } from './ScenarioComparison';
import { ChargingPlanner } from './ChargingPlanner';
import MonthlyBudget from '../components/MonthlyBudget';
import { useI18n } from '../store/I18nContext';

export function Results({ onBack }) {
  const [activeTab, setActiveTab] = useState(0); 
  const { result, selectedICE, selectedEV, parameters } = useCalculation();
  const { t } = useI18n();

  if (!result) return null;

  return (
    <div style={{ minHeight: '100vh', display: 'flex', flexDirection: 'column' }}>
      
      {/* Header */}
      <div style={{ display: 'flex', alignItems: 'center', padding: '16px 24px 0 24px' }}>
        <button onClick={onBack} style={{ width: '44px', height: '44px', borderRadius: '50%', background: 'var(--ds-surface)', border: '1px solid var(--ds-surface-border)', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
          <ChevronLeft size={20} color="var(--ds-text-primary)" strokeWidth={3} />
        </button>

      </div>

      {/* Segmented Picker */}
      <div style={{ padding: '16px 24px 8px 24px' }}>
        <div style={{ display: 'flex', background: 'var(--ds-surface-raised)', borderRadius: '50px', padding: '2px', border: '1px solid var(--ds-surface-border)' }}>
          <div 
            onClick={() => setActiveTab(0)}
            style={{ flex: 1, padding: '10px 4px', textAlign: 'center', fontSize: '12px', fontWeight: activeTab === 0 ? 700 : 500, borderRadius: '50px', cursor: 'pointer', background: activeTab === 0 ? 'var(--ds-surface)' : 'transparent', color: activeTab === 0 ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)', boxShadow: activeTab === 0 ? '0 2px 4px rgba(0,0,0,0.1)' : 'none', transition: 'all 0.3s' }}
          >
            Karar Merkezi
          </div>
          <div 
            onClick={() => setActiveTab(1)}
            style={{ flex: 1, padding: '10px 4px', textAlign: 'center', fontSize: '12px', fontWeight: activeTab === 1 ? 700 : 500, borderRadius: '50px', cursor: 'pointer', background: activeTab === 1 ? 'var(--ds-surface)' : 'transparent', color: activeTab === 1 ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)', boxShadow: activeTab === 1 ? '0 2px 4px rgba(0,0,0,0.1)' : 'none', transition: 'all 0.3s' }}
          >
            Detaylı Analiz
          </div>
          <div 
            onClick={() => setActiveTab(2)}
            style={{ flex: 1, padding: '10px 4px', textAlign: 'center', fontSize: '12px', fontWeight: activeTab === 2 ? 700 : 500, borderRadius: '50px', cursor: 'pointer', background: activeTab === 2 ? 'var(--ds-surface)' : 'transparent', color: activeTab === 2 ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)', boxShadow: activeTab === 2 ? '0 2px 4px rgba(0,0,0,0.1)' : 'none', transition: 'all 0.3s' }}
          >
            {t('scenarioComparisonTab')}
          </div>
          <div 
            onClick={() => setActiveTab(3)}
            style={{ flex: 1, padding: '10px 2px', textAlign: 'center', fontSize: '11px', fontWeight: activeTab === 3 ? 700 : 500, borderRadius: '50px', cursor: 'pointer', background: activeTab === 3 ? 'var(--ds-surface)' : 'transparent', color: activeTab === 3 ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)', boxShadow: activeTab === 3 ? '0 2px 4px rgba(0,0,0,0.1)' : 'none', transition: 'all 0.3s' }}
          >
            {t('chargingPlanTab')}
          </div>
          <div 
            onClick={() => setActiveTab(4)}
            style={{ flex: 1, padding: '10px 2px', textAlign: 'center', fontSize: '11px', fontWeight: activeTab === 4 ? 700 : 500, borderRadius: '50px', cursor: 'pointer', background: activeTab === 4 ? 'var(--ds-surface)' : 'transparent', color: activeTab === 4 ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)', boxShadow: activeTab === 4 ? '0 2px 4px rgba(0,0,0,0.1)' : 'none', transition: 'all 0.3s' }}
          >
            {t('monthlyBudgetTab')}
          </div>
        </div>
      </div>

      {/* Content */}
      <div style={{ flex: 1 }}>
        {activeTab === 0 && <DecisionCenter />}
        {activeTab === 1 && <DetailedAnalysis />}
        {activeTab === 2 && <ScenarioComparison lang="tr" />}
        {activeTab === 3 && <ChargingPlanner lang="tr" />}
        {activeTab === 4 && <MonthlyBudget lang="tr" />}
      </div>

    </div>
  );
}
