import React, { useState, useEffect } from 'react';
import { useCalculation } from '../store/CalculationStore';
import { Zap, Fuel, AlertCircle, Home, Route } from 'lucide-react';

export function ScenarioComparison() {
  const { parameters, getHypotheticalResult } = useCalculation();
  const [appear, setAppear] = useState(false);

  useEffect(() => {
    const timer = setTimeout(() => setAppear(true), 100);
    return () => clearTimeout(timer);
  }, []);

  const formatCurrency = (val) => new Intl.NumberFormat('tr-TR', { maximumFractionDigits: 0 }).format(val);
  const years = parameters.yearsOfOwnership;
  const months = years * 12;

  const currentRes = getHypotheticalResult(parameters);
  const currentSavings = currentRes ? (currentRes.totalOperatingSavings / months) : 0;
  const currentEvCost = currentRes ? (currentRes.evOperatingCost / months) : 0;
  const currentIceCost = currentRes ? (currentRes.iceOperatingCost / months) : 0;

  const publicOnlyParams = { ...parameters, evHomeChargingRatio: 0 };
  const publicRes = getHypotheticalResult(publicOnlyParams);
  const publicSavings = publicRes ? (publicRes.totalOperatingSavings / months) : 0;
  const publicEvCost = publicRes ? (publicRes.evOperatingCost / months) : 0;

  const highMileageParams = { ...parameters, annualDrivingDistance: parameters.annualDrivingDistance * 1.5 };
  const highMileageRes = getHypotheticalResult(highMileageParams);
  const highMileageSavings = highMileageRes ? (highMileageRes.totalOperatingSavings / months) : 0;
  const highMileageEvCost = highMileageRes ? (highMileageRes.evOperatingCost / months) : 0;
  const highMileageIceCost = highMileageRes ? (highMileageRes.iceOperatingCost / months) : 0;

  if (!currentRes) return null;

  return (
    <div style={{ padding: '16px 24px 80px 24px', display: 'flex', flexDirection: 'column', gap: '24px' }}>
      
      {/* Hero Header */}
      <div style={{ 
        opacity: appear ? 1 : 0, 
        transform: appear ? 'translateY(0)' : 'translateY(10px)', 
        transition: 'all 0.6s cubic-bezier(0.2, 0.8, 0.2, 1)' 
      }}>
        <h2 style={{ fontSize: '24px', fontWeight: 800, color: 'var(--ds-text-primary)' }}>Aylık Bütçe Senaryoları</h2>
        <p style={{ fontSize: '15px', color: 'var(--ds-text-secondary)', marginTop: '4px', lineHeight: 1.4 }}>
          Farklı kullanım senaryolarında aylık cebinizden çıkacak net miktarı görün.
        </p>
      </div>

      <div style={{ display: 'flex', flexDirection: 'column', gap: '16px' }}>
        
        {/* Scenario 1: Current */}
        <ScenarioCard 
          title="Mevcut Kullanımınız" 
          subtitle={`Yılda ${formatCurrency(parameters.annualDrivingDistance)} km, %${parameters.evHomeChargingRatio} evden şarj`}
          icon={<Home size={20} color="var(--ds-accent)" />}
          iceCost={currentIceCost}
          evCost={currentEvCost}
          savings={currentSavings}
          delay={100}
          appear={appear}
          formatCurrency={formatCurrency}
        />

        {/* Scenario 2: Public Charging Only */}
        <ScenarioCard 
          title="Sadece Hızlı Şarj (DC)" 
          subtitle="Evde şarj imkanınızın hiç olmadığını varsayarsak"
          icon={<Zap size={20} color="var(--ds-accent-warm)" />}
          iceCost={currentIceCost} // ICE cost doesn't change here
          evCost={publicEvCost}
          savings={publicSavings}
          delay={200}
          appear={appear}
          formatCurrency={formatCurrency}
          warning={publicSavings < 0 ? "Hızlı şarj fiyatlarıyla ICE daha avantajlı" : null}
        />

        {/* Scenario 3: High Mileage */}
        <ScenarioCard 
          title="Yoğun Kullanım (+%50)" 
          subtitle={`Yılda ${formatCurrency(highMileageParams.annualDrivingDistance)} km yaparsanız`}
          icon={<Route size={20} color="var(--ds-text-primary)" />}
          iceCost={highMileageIceCost}
          evCost={highMileageEvCost}
          savings={highMileageSavings}
          delay={300}
          appear={appear}
          formatCurrency={formatCurrency}
          highlight
        />

      </div>

      {/* Recommendation Engine */}
      <div className="glass-card" style={{ 
        padding: '20px', 
        opacity: appear ? 1 : 0, 
        transform: appear ? 'translateY(0)' : 'translateY(20px)', 
        transition: 'all 0.6s 400ms cubic-bezier(0.2, 0.8, 0.2, 1)',
        background: 'var(--ds-surface-raised)',
        borderLeft: '4px solid var(--ds-accent)'
      }}>
        <div style={{ fontSize: '14px', fontWeight: 700, color: 'var(--ds-accent)', textTransform: 'uppercase', marginBottom: '8px' }}>
          Akıllı Karar Özeti
        </div>
        <div style={{ fontSize: '16px', fontWeight: 500, color: 'var(--ds-text-primary)', lineHeight: 1.5 }}>
          {publicSavings > 0 
            ? `Sadece dışarıda hızlı şarj kullansanız bile aylık ₺${formatCurrency(publicSavings)} işletim kârınız oluyor. Yoğun kullanımda ise bu avantaj ₺${formatCurrency(highMileageSavings)} seviyesine çıkıyor.`
            : `Dışarıdan hızlı şarj kullanmak maliyeti çok artırıyor (Aylık zarar: ₺${formatCurrency(Math.abs(publicSavings))}). Elektrikli aracın avantajlı kalması için ev veya iş yerinden şarj imkanı şart.`
          }
        </div>
      </div>

    </div>
  );
}

function ScenarioCard({ title, subtitle, icon, iceCost, evCost, savings, appear, delay, formatCurrency, highlight, warning }) {
  const isEvBetter = savings >= 0;

  return (
    <div className="glass-card" style={{ 
      padding: '20px', 
      display: 'flex', 
      flexDirection: 'column', 
      gap: '16px',
      opacity: appear ? 1 : 0, 
      transform: appear ? 'translateX(0)' : 'translateX(20px)', 
      transition: `all 0.6s ${delay}ms cubic-bezier(0.2, 0.8, 0.2, 1)`,
      border: highlight ? '1px solid rgba(10, 132, 255, 0.3)' : '1px solid var(--ds-surface-border)'
    }}>
      
      <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
        <div style={{ width: '40px', height: '40px', borderRadius: '12px', background: 'var(--ds-surface-raised)', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
          {icon}
        </div>
        <div>
          <div style={{ fontSize: '16px', fontWeight: 700, color: 'var(--ds-text-primary)' }}>{title}</div>
          <div style={{ fontSize: '13px', fontWeight: 500, color: 'var(--ds-text-secondary)' }}>{subtitle}</div>
        </div>
      </div>

      <div style={{ display: 'flex', gap: '12px' }}>
        <div style={{ flex: 1, padding: '12px', background: 'var(--ds-surface-raised)', borderRadius: '12px' }}>
          <div style={{ fontSize: '12px', fontWeight: 600, color: 'var(--ds-text-secondary)', marginBottom: '4px', display: 'flex', alignItems: 'center', gap: '4px' }}>
            <Fuel size={14} /> İçten Yanmalı
          </div>
          <div style={{ fontSize: '18px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-secondary)' }}>
            ₺{formatCurrency(iceCost)}
          </div>
        </div>
        <div style={{ flex: 1, padding: '12px', background: 'rgba(10, 132, 255, 0.05)', borderRadius: '12px' }}>
          <div style={{ fontSize: '12px', fontWeight: 600, color: 'var(--ds-text-primary)', marginBottom: '4px', display: 'flex', alignItems: 'center', gap: '4px' }}>
            <Zap size={14} color="var(--ds-accent)" /> Elektrikli
          </div>
          <div style={{ fontSize: '18px', fontWeight: 700, fontFamily: 'monospace', color: 'var(--ds-text-primary)' }}>
            ₺{formatCurrency(evCost)}
          </div>
        </div>
      </div>

      <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', borderTop: '1px solid var(--ds-surface-border)', paddingTop: '16px' }}>
        <div style={{ fontSize: '14px', fontWeight: 600, color: 'var(--ds-text-tertiary)' }}>Aylık Fark</div>
        <div style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
          {warning && <AlertCircle size={14} color="var(--ds-accent-warm)" />}
          <span style={{ fontSize: '18px', fontWeight: 800, color: isEvBetter ? 'var(--ds-accent)' : 'var(--ds-text-secondary)' }}>
            {isEvBetter ? `+₺${formatCurrency(savings)}` : `-₺${formatCurrency(Math.abs(savings))}`}
          </span>
        </div>
      </div>

    </div>
  );
}
