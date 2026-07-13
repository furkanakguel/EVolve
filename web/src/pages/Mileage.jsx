import React from 'react';
import { useCalculation } from '../store/CalculationStore';
import { ChevronRight, ChevronLeft } from 'lucide-react';

export function Mileage({ onNext, onBack }) {
  const { parameters, updateParameter } = useCalculation();

  return (
    <div className="fade-in" style={{ padding: '16px 24px 120px 24px' }}>
      
      {/* Header */}
      <div style={{ display: 'flex', alignItems: 'center', marginBottom: '32px' }}>
        <button onClick={onBack} style={{ width: '44px', height: '44px', borderRadius: '50%', background: 'var(--ds-surface-raised)', border: '1px solid var(--ds-surface-border)', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
          <ChevronLeft size={20} color="var(--ds-text-primary)" strokeWidth={3} />
        </button>
        <div style={{ flex: 1 }} />
      </div>

      <div style={{ marginBottom: '40px' }}>
        <h1 style={{ fontSize: '32px', fontWeight: 800, letterSpacing: '-1px' }}>Kullanım</h1>
        <p style={{ color: 'var(--ds-text-secondary)', fontSize: '15px', marginTop: '8px' }}>
          Maliyetleri doğru hesaplayabilmemiz için yıllık kullanım alışkanlıklarınızı girin.
        </p>
      </div>

      <div style={{ display: 'flex', flexDirection: 'column', gap: '24px' }}>
        
        {/* Yıllık Kilometre */}
        <div className="glass-card" style={{ padding: '24px', display: 'flex', flexDirection: 'column', gap: '16px' }}>
          <div>
            <div style={{ fontSize: '15px', fontWeight: 600 }}>Yıllık Kilometre</div>
            <div style={{ fontSize: '13px', color: 'var(--ds-text-secondary)', marginTop: '4px' }}>Yılda ortalama kaç km yapıyorsunuz?</div>
          </div>
          
          <div style={{ display: 'flex', alignItems: 'baseline', gap: '4px', justifyContent: 'center', margin: '16px 0' }}>
            <span style={{ fontSize: '40px', fontWeight: 800, color: 'var(--ds-text-primary)', letterSpacing: '-1px' }}>
              {new Intl.NumberFormat('tr-TR').format(parameters.annualDrivingDistance)}
            </span>
            <span style={{ fontSize: '18px', fontWeight: 600, color: 'var(--ds-text-secondary)' }}>km</span>
          </div>

          <input 
            type="range" 
            min="5000" 
            max="100000" 
            step="1000" 
            value={parameters.annualDrivingDistance}
            onChange={(e) => updateParameter('annualDrivingDistance', parseFloat(e.target.value))}
          />
        </div>

        {/* Kullanım Süresi */}
        <div className="glass-card" style={{ padding: '24px', display: 'flex', flexDirection: 'column', gap: '16px' }}>
          <div>
            <div style={{ fontSize: '15px', fontWeight: 600 }}>Sahip Olma Süresi</div>
            <div style={{ fontSize: '13px', color: 'var(--ds-text-secondary)', marginTop: '4px' }}>Aracı tahmini kaç yıl kullanacaksınız?</div>
          </div>
          
          <div style={{ display: 'flex', alignItems: 'baseline', gap: '4px', justifyContent: 'center', margin: '16px 0' }}>
            <span style={{ fontSize: '40px', fontWeight: 800, color: 'var(--ds-text-primary)', letterSpacing: '-1px' }}>
              {parameters.yearsOfOwnership}
            </span>
            <span style={{ fontSize: '18px', fontWeight: 600, color: 'var(--ds-text-secondary)' }}>Yıl</span>
          </div>

          <input 
            type="range" 
            min="1" 
            max="15" 
            step="1" 
            value={parameters.yearsOfOwnership}
            onChange={(e) => updateParameter('yearsOfOwnership', parseFloat(e.target.value))}
          />
        </div>

      </div>

      {/* Floating Continue Button */}
      <div style={{ position: 'fixed', bottom: 0, left: 0, right: 0, padding: '24px', background: 'linear-gradient(to top, rgba(0,0,0,1) 0%, rgba(0,0,0,0) 100%)', pointerEvents: 'none' }}>
        <div style={{ maxWidth: '600px', margin: '0 auto', pointerEvents: 'auto' }}>
          <button 
            onClick={onNext}
            style={{ width: '100%', padding: '16px', borderRadius: '14px', background: 'var(--ds-accent)', color: 'white', fontSize: '16px', fontWeight: 700, display: 'flex', justifyContent: 'center', alignItems: 'center', gap: '8px', transition: 'all 0.3s' }}
          >
            Sonuçları Gör <ChevronRight size={20} />
          </button>
        </div>
      </div>

    </div>
  );
}
