import React from 'react';
import { useCalculation } from '../store/CalculationStore';
import { CheckCircle, AlertTriangle, SlidersHorizontal } from 'lucide-react';

export function DecisionCenter() {
  const { result, parameters, updateParameter, getSuitabilityScore, getDecisionInsights, getBreakEvenYears } = useCalculation();
  
  if (!result) return null;

  const score = getSuitabilityScore();
  const evFavorable = score >= 50;
  
  const insights = getDecisionInsights();
  const be = getBreakEvenYears();

  return (
    <div className="fade-in" style={{ padding: '16px 24px 80px 24px', display: 'flex', flexDirection: 'column', gap: '24px' }}>
      
      {/* Score Ring */}
      <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '16px' }}>
        <div style={{ position: 'relative', width: '180px', height: '180px' }}>
          <svg width="180" height="180" viewBox="0 0 180 180">
            <circle 
              cx="90" cy="90" r="80" 
              fill="none" 
              stroke="var(--ds-surface-border)" 
              strokeWidth="20" 
              opacity="0.3" 
            />
            <circle 
              cx="90" cy="90" r="80" 
              fill="none" 
              stroke={evFavorable ? 'var(--ds-accent)' : 'var(--ds-accent-warm)'} 
              strokeWidth="20" 
              strokeLinecap="round"
              strokeDasharray={`${(score / 100) * (2 * Math.PI * 80)} ${2 * Math.PI * 80}`}
              transform="rotate(-90 90 90)"
              style={{ filter: `drop-shadow(0 0 10px ${evFavorable ? 'rgba(10, 132, 255, 0.4)' : 'rgba(255, 69, 58, 0.4)'})` }}
            />
          </svg>
          <div style={{ position: 'absolute', top: 0, left: 0, right: 0, bottom: 0, display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center' }}>
            <div style={{ fontSize: '42px', fontWeight: 800, color: 'var(--ds-text-primary)', lineHeight: 1 }}>
              {Math.round(score)}%
            </div>
            <div style={{ fontSize: '14px', fontWeight: 500, color: 'var(--ds-text-secondary)', marginTop: '4px', textAlign: 'center' }}>
              Uygunluk<br/>Skoru
            </div>
          </div>
        </div>
        <div style={{ fontSize: '16px', fontWeight: 600, color: evFavorable ? 'var(--ds-accent)' : 'var(--ds-accent-warm)' }}>
          {evFavorable ? 'Elektrikli Araç Uygun' : 'İçten Yanmalı Daha Uygun'}
        </div>
      </div>

      {/* Summary Text */}
      <div className="glass-card" style={{ padding: '20px' }}>
        {!evFavorable ? (
          <div style={{ fontSize: '18px', fontWeight: 500, color: 'var(--ds-text-primary)', lineHeight: 1.5 }}>
            Seçtiğiniz senaryoda elektrikli aracın yüksek maliyeti, işletim tasarruflarıyla kapanamıyor. <span style={{ fontWeight: 800 }}>İçten yanmalı araç</span> finansal olarak daha avantajlı.
          </div>
        ) : be && be > 0 ? (
          <div style={{ fontSize: '18px', fontWeight: 500, color: 'var(--ds-text-primary)', lineHeight: 1.5 }}>
            Elektrikli aracın ilk alımdaki fiyat farkı, işletim maliyetlerindeki tasarrufla yaklaşık <span style={{ fontWeight: 800 }}>{be.toFixed(1)} yıl</span> içinde kendini amorti ediyor.
          </div>
        ) : (
          <div style={{ fontSize: '18px', fontWeight: 500, color: 'var(--ds-text-primary)', lineHeight: 1.5 }}>
            Seçtiğiniz senaryoda elektrikli araç ilk günden itibaren hem işletim hem fiyat olarak avantaj sağlıyor.
          </div>
        )}
      </div>

      {/* Pros / Cons */}
      <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
        <div style={{ fontSize: '16px', fontWeight: 700, color: 'var(--ds-text-secondary)', padding: '0 8px' }}>
          Karar Analizi
        </div>
        
        {insights.map((insight, idx) => (
          <div key={idx} className="glass-card" style={{ padding: '16px', display: 'flex', alignItems: 'center', gap: '12px', background: 'var(--ds-surface-raised)' }}>
            {insight.isPositive ? (
              <CheckCircle size={20} color="var(--ds-accent)" />
            ) : (
              <AlertTriangle size={20} color="var(--ds-accent-warm)" />
            )}
            <div style={{ fontSize: '15px', fontWeight: 500, color: 'var(--ds-text-primary)' }}>
              {insight.text}
            </div>
          </div>
        ))}
      </div>

      {/* Simulator */}
      <div style={{ display: 'flex', flexDirection: 'column', gap: '20px', marginBottom: '40px' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '8px', padding: '0 8px' }}>
          <SlidersHorizontal size={20} color="var(--ds-text-tertiary)" />
          <span style={{ fontSize: '16px', fontWeight: 700, color: 'var(--ds-text-secondary)' }}>Senaryo Simülatörü</span>
        </div>
        
        <div className="glass-card" style={{ padding: '20px', display: 'flex', flexDirection: 'column', gap: '16px' }}>
          
          <SimulatorSlider 
            title="Yıllık Kilometre"
            value={parameters.annualDrivingDistance}
            onChange={(val) => updateParameter('annualDrivingDistance', val)}
            min={5000} max={50000} step={1000}
            format={(val) => `${new Intl.NumberFormat('tr-TR').format(val)} km`}
          />
          
          <SimulatorSlider 
            title="Kullanım Süresi"
            value={parameters.yearsOfOwnership}
            onChange={(val) => updateParameter('yearsOfOwnership', val)}
            min={1} max={10} step={1}
            format={(val) => `${val} Yıl`}
          />
          
          <SimulatorSlider 
            title="Evden Şarj Oranı"
            value={parameters.evHomeChargingRatio}
            onChange={(val) => updateParameter('evHomeChargingRatio', val)}
            min={0} max={100} step={5}
            format={(val) => `%${val}`}
          />
          
          <SimulatorSlider 
            title="Benzin Litre Fiyatı"
            value={parameters.iceFuelPrice}
            onChange={(val) => updateParameter('iceFuelPrice', val)}
            min={20} max={70} step={0.5}
            format={(val) => `₺${val.toFixed(2)}`}
          />

        </div>
      </div>

    </div>
  );
}

function SimulatorSlider({ title, value, onChange, min, max, step, format }) {
  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <span style={{ fontSize: '14px', fontWeight: 500, color: 'var(--ds-text-secondary)' }}>{title}</span>
        <span style={{ fontSize: '14px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-primary)' }}>{format(value)}</span>
      </div>
      <input 
        type="range" 
        min={min} max={max} step={step} 
        value={value} 
        onChange={(e) => onChange(parseFloat(e.target.value))} 
        style={{ width: '100%', accentColor: 'var(--ds-accent)' }}
      />
    </div>
  );
}
