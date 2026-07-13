import React, { useState, useEffect } from 'react';
import { useCalculation } from '../store/CalculationStore';
import { ChevronDown, ChevronUp, CarFront, Zap, Fuel, Clock, Route, CheckCircle, AlertTriangle } from 'lucide-react';

export function DetailedAnalysis() {
  const { 
    result, 
    parameters,
    selectedICE,
    selectedEV,
    getDecisionInsights
  } = useCalculation();
  
  const [appear, setAppear] = useState(false);
  const [showBreakdown, setShowBreakdown] = useState(false);
  const [includeCarPrice, setIncludeCarPrice] = useState(false);
  
  useEffect(() => {
    const timer = setTimeout(() => setAppear(true), 100);
    return () => clearTimeout(timer);
  }, []);
  
  if (!result || !selectedICE || !selectedEV) return null;

  const insights = getDecisionInsights();
  const formatCurrency = (val) => new Intl.NumberFormat('tr-TR', { maximumFractionDigits: 0 }).format(val);

  const activeSavings = includeCarPrice ? result.totalTCOSavings : result.totalOperatingSavings;
  const iceCost = includeCarPrice ? result.iceTotalCost : result.iceOperatingCost;
  const evCost = includeCarPrice ? result.evTotalCost : result.evOperatingCost;
  const isEvBetter = activeSavings >= 0;
  const annualSavings = Math.abs(activeSavings) / parameters.yearsOfOwnership;

  return (
    <div style={{ paddingBottom: '80px', paddingTop: '16px' }}>

      {/* VS Hero Cards */}
      <div style={{ display: 'flex', alignItems: 'center', gap: '16px', padding: '0 24px', marginBottom: '16px', opacity: appear ? 1 : 0, transform: appear ? 'translateY(0)' : 'translateY(10px)', transition: 'all 0.6s cubic-bezier(0.2, 0.8, 0.2, 1)' }}>
        
        {/* ICE Car */}
        <div className="glass-card" style={{ flex: 1, padding: '16px 8px', display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '12px' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
            <span style={{ fontSize: '12px', fontWeight: 700, color: 'var(--ds-text-secondary)' }}>İçten Yanmalı</span>
          </div>
          <div style={{ height: '50px', display: 'flex', alignItems: 'center', justifyContent: 'center', color: 'var(--ds-text-secondary)' }}>
            <CarFront size={40} strokeWidth={1.5} />
          </div>
          <div style={{ fontSize: '14px', fontWeight: 700, color: 'var(--ds-text-primary)', whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis', width: '100%', textAlign: 'center' }}>
            {selectedICE.engineLabel}
          </div>
        </div>

        <div style={{ padding: '8px', background: 'var(--ds-surface-border)', borderRadius: '50%', fontSize: '14px', fontWeight: 900, color: 'var(--ds-text-tertiary)' }}>
          VS
        </div>

        {/* EV Car */}
        <div className="glass-card" style={{ flex: 1, padding: '16px 8px', display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '12px', border: '2px solid rgba(10, 132, 255, 0.5)' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
            <span style={{ fontSize: '12px', fontWeight: 700, color: 'var(--ds-text-secondary)' }}>Elektrikli</span>
          </div>
          <div style={{ height: '50px', display: 'flex', alignItems: 'center', justifyContent: 'center', color: 'var(--ds-accent)' }}>
            <Zap size={40} strokeWidth={1.5} />
          </div>
          <div style={{ fontSize: '14px', fontWeight: 700, color: 'var(--ds-text-primary)', whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis', width: '100%', textAlign: 'center' }}>
            {selectedEV.engineLabel}
          </div>
        </div>
      </div>

      {/* Mode Toggle */}
      <div style={{ padding: '0 24px', marginBottom: '4px', opacity: appear ? 1 : 0, transform: appear ? 'translateY(0)' : 'translateY(10px)', transition: 'all 0.6s cubic-bezier(0.2, 0.8, 0.2, 1)' }}>
        <div style={{ background: 'var(--ds-surface)', border: '1px solid var(--ds-surface-border)', borderRadius: '50px', padding: '12px 24px', display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '12px' }}>
          <span style={{ fontSize: '12px', fontWeight: !includeCarPrice ? 700 : 500, color: !includeCarPrice ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)' }}>
            Sadece Kullanım
          </span>
          <div className={`toggle-track ${includeCarPrice ? 'active' : ''}`} onClick={() => setIncludeCarPrice(!includeCarPrice)}>
            <div className="toggle-thumb" />
          </div>
          <span style={{ fontSize: '12px', fontWeight: includeCarPrice ? 700 : 500, color: includeCarPrice ? 'var(--ds-text-primary)' : 'var(--ds-text-tertiary)' }}>
            Araç Fiyatı Dahil
          </span>
        </div>
      </div>

      {/* Hero Savings */}
      <div style={{ padding: '24px', opacity: appear ? 1 : 0, transform: appear ? 'scale(1)' : 'scale(0.96)', transition: 'all 0.6s cubic-bezier(0.2, 0.8, 0.2, 1)' }}>
        <div className="glass-card" style={{ padding: '24px', display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '16px' }}>
          
          <div style={{ padding: '6px 12px', background: 'var(--ds-surface-raised)', borderRadius: '50px', fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-tertiary)' }}>
            {parameters.yearsOfOwnership} Yıllık Senaryo ({formatCurrency(result.totalMileage)} km)
          </div>

          <div style={{ fontSize: '14px', fontWeight: 700, color: isEvBetter ? 'var(--ds-accent)' : 'var(--ds-text-secondary)', textTransform: 'uppercase', letterSpacing: '1.5px', textAlign: 'center' }}>
            {isEvBetter ? 'Toplam Elektrikli Avantajı' : 'Toplam İçten Yanmalı Avantajı'}
          </div>

          <div style={{ display: 'flex', alignItems: 'flex-start', gap: '4px' }}>
            <span style={{ fontSize: '32px', fontWeight: 700, color: 'var(--ds-text-secondary)', marginTop: '8px' }}>₺</span>
            <span style={{ fontSize: '56px', fontWeight: 900, color: 'var(--ds-text-primary)', letterSpacing: '-1px' }}>
              {formatCurrency(Math.abs(activeSavings))}
            </span>
          </div>

          <div style={{ fontSize: '14px', fontWeight: 500, color: 'var(--ds-text-tertiary)', marginTop: '-8px' }}>
            Yıllık Ortalama Fark: ₺{formatCurrency(annualSavings)}
          </div>

          <div style={{ display: 'flex', gap: '12px', marginTop: '8px' }}>
            <div style={{ padding: '8px 12px', background: 'var(--ds-surface-raised)', borderRadius: '50px', display: 'flex', alignItems: 'center', gap: '6px' }}>
              <Fuel size={14} color="var(--ds-text-tertiary)" />
              <span style={{ fontSize: '12px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-secondary)' }}>ICE: ₺{formatCurrency(iceCost)}</span>
            </div>
            <div style={{ padding: '8px 12px', background: 'rgba(10, 132, 255, 0.1)', borderRadius: '50px', display: 'flex', alignItems: 'center', gap: '6px' }}>
              <Zap size={14} color="var(--ds-accent)" />
              <span style={{ fontSize: '12px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-primary)' }}>EV: ₺{formatCurrency(evCost)}</span>
            </div>
          </div>

        </div>
      </div>

      {/* Time & Per KM */}
      <div style={{ display: 'flex', gap: '16px', padding: '0 24px', opacity: appear ? 1 : 0, transform: appear ? 'translateY(0)' : 'translateY(20px)', transition: 'all 0.6s cubic-bezier(0.2, 0.8, 0.2, 1)' }}>
        
        <div className="glass-card" style={{ flex: 1, padding: '20px', display: 'flex', flexDirection: 'column', gap: '16px' }}>
          <Clock size={24} color="var(--ds-text-tertiary)" />
          <div>
            <div style={{ fontSize: '36px', fontWeight: 700, color: 'var(--ds-text-primary)' }}>{Math.round(result.timeSavedHours)}</div>
            <div style={{ fontSize: '14px', fontWeight: 500, color: 'var(--ds-text-secondary)' }}>Saat</div>
          </div>
          <div style={{ fontSize: '12px', fontWeight: 600, color: 'var(--ds-text-tertiary)' }}>Zaman Tasarrufu</div>
        </div>

        <div className="glass-card" style={{ flex: 1, padding: '20px', display: 'flex', flexDirection: 'column', gap: '16px' }}>
          <Route size={24} color="var(--ds-text-tertiary)" />
          <div>
            <div style={{ display: 'flex', alignItems: 'baseline', gap: '2px' }}>
              <span style={{ fontSize: '18px', fontWeight: 700, color: 'var(--ds-text-secondary)' }}>₺</span>
              <span style={{ fontSize: '36px', fontWeight: 700, color: 'var(--ds-text-primary)' }}>{result.evPerKmCost.toFixed(2)}</span>
            </div>
            <div style={{ fontSize: '14px', fontWeight: 500, color: 'var(--ds-text-secondary)' }}>Kilometre Maliyeti</div>
          </div>
          <div style={{ fontSize: '12px', fontWeight: 600, color: 'var(--ds-text-tertiary)' }}>ICE: ₺{result.icePerKmCost.toFixed(2)}</div>
        </div>

      </div>

      {/* TCO Chart Section */}
      <div style={{ padding: '24px', opacity: appear ? 1 : 0, transform: appear ? 'translateY(0)' : 'translateY(30px)', transition: 'all 0.6s cubic-bezier(0.2, 0.8, 0.2, 1)' }}>
        <div className="glass-card" style={{ padding: '24px', display: 'flex', flexDirection: 'column', gap: '24px' }}>
          <div style={{ fontSize: '14px', fontWeight: 700, color: 'var(--ds-text-tertiary)', textTransform: 'uppercase', letterSpacing: '1.5px' }}>
            Maliyet Karşılaştırması
          </div>
          
          <div style={{ display: 'flex', flexDirection: 'column', gap: '16px' }}>
            
            <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
              <div style={{ width: '30px', fontSize: '12px', fontWeight: 700, color: 'var(--ds-text-secondary)' }}>ICE</div>
              <div style={{ flex: 1, height: '24px', background: 'var(--ds-surface-raised)', borderRadius: '4px', overflow: 'hidden' }}>
                <div style={{ width: `${(iceCost / Math.max(iceCost, evCost)) * 100}%`, height: '100%', background: 'var(--ds-text-secondary)' }} />
              </div>
              <div style={{ fontSize: '12px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-secondary)' }}>₺{formatCurrency(iceCost)}</div>
            </div>

            <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
              <div style={{ width: '30px', fontSize: '12px', fontWeight: 700, color: 'var(--ds-text-primary)' }}>EV</div>
              <div style={{ flex: 1, height: '24px', background: 'var(--ds-surface-raised)', borderRadius: '4px', overflow: 'hidden' }}>
                <div style={{ width: `${(evCost / Math.max(iceCost, evCost)) * 100}%`, height: '100%', background: 'var(--ds-accent)' }} />
              </div>
              <div style={{ fontSize: '12px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-primary)' }}>₺{formatCurrency(evCost)}</div>
            </div>

          </div>
        </div>
      </div>

      {/* Breakdown Toggle */}
      <div style={{ padding: '0 24px 0 24px' }}>
        <button onClick={() => setShowBreakdown(!showBreakdown)} style={{ display: 'flex', gap: '8px', alignItems: 'center', color: 'var(--ds-text-primary)', fontSize: '15px' }}>
          {showBreakdown ? 'Detayları Gizle' : 'Detayları Göster'}
          {showBreakdown ? <ChevronUp size={16} /> : <ChevronDown size={16} />}
        </button>
      </div>

      {/* Detailed Breakdown */}
      {showBreakdown && (
        <div style={{ padding: '16px 24px' }}>
          <div className="glass-card" style={{ padding: '8px 0' }}>
            
            <div style={{ display: 'flex', padding: '0 24px 8px 24px' }}>
              <div style={{ flex: 1 }}></div>
              <div style={{ width: '80px', textAlign: 'right', fontSize: '12px', fontWeight: 700, color: 'var(--ds-text-tertiary)' }}>ICE</div>
              <div style={{ width: '80px', textAlign: 'right', fontSize: '12px', fontWeight: 700, color: 'var(--ds-text-tertiary)' }}>EV</div>
            </div>

            <BreakdownRow title="Yakıt / Enerji" ice={result.iceFuelCost} ev={result.evEnergyCost} formatCurrency={formatCurrency} />
            <BreakdownRow title="Yıllık Bakım" ice={result.iceMaintenanceCost} ev={result.evMaintenanceCost} formatCurrency={formatCurrency} />
            
            {includeCarPrice && (
              <>
                <div style={{ height: '1px', background: 'var(--ds-surface-border)', margin: '4px 0' }} />
                <BreakdownRow title="MTV" ice={result.iceTaxCost} ev={result.evTaxCost} formatCurrency={formatCurrency} />
                <BreakdownRow title="Kasko & Sigorta" ice={result.iceInsuranceCost} ev={result.evInsuranceCost} formatCurrency={formatCurrency} />
                <div style={{ height: '1px', background: 'var(--ds-surface-border)', margin: '4px 0' }} />
                <BreakdownRow title="Değer Kaybı" ice={result.iceDepreciationCost} ev={result.evDepreciationCost} formatCurrency={formatCurrency} />
                <BreakdownRow title="Ev Şarj Kurulumu" ice={0} ev={result.evHomeChargerCost} formatCurrency={formatCurrency} />
              </>
            )}

            <div style={{ height: '1px', background: 'var(--ds-surface-border)', margin: '8px 20px 0 20px' }} />
            
            <div style={{ display: 'flex', padding: '16px 20px' }}>
              <div style={{ flex: 1, fontSize: '15px', fontWeight: 700, color: 'var(--ds-text-primary)' }}>Toplam</div>
              <div style={{ width: '80px', textAlign: 'right', fontSize: '14px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-secondary)' }}>{formatCurrency(iceCost)}</div>
              <div style={{ width: '80px', textAlign: 'right', fontSize: '14px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-accent)' }}>{formatCurrency(evCost)}</div>
            </div>

          </div>
        </div>
      )}

    </div>
  );
}

function BreakdownRow({ title, ice, ev, formatCurrency }) {
  return (
    <div style={{ display: 'flex', padding: '12px 20px' }}>
      <div style={{ flex: 1, fontSize: '14px', fontWeight: 500, color: 'var(--ds-text-primary)' }}>{title}</div>
      <div style={{ width: '80px', textAlign: 'right', fontSize: '13px', fontWeight: 600, fontFamily: 'monospace', color: 'var(--ds-text-secondary)' }}>₺{formatCurrency(ice)}</div>
      <div style={{ width: '80px', textAlign: 'right', fontSize: '13px', fontWeight: 700, fontFamily: 'monospace', color: ev > 0 ? 'var(--ds-accent)' : 'var(--ds-text-tertiary)' }}>₺{formatCurrency(ev)}</div>
    </div>
  );
}
