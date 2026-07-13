import React, { useState, useEffect } from 'react';
import { useCalculation } from '../store/CalculationStore';
import { useI18n } from '../store/I18nContext';
import { iceBrands, evBrands } from '../data/cars';
import { ChevronRight } from 'lucide-react';

export function CarSelection({ onNext }) {
  const { 
    selectedICE, setSelectedICE, 
    selectedEV, setSelectedEV,
    setDefaultParameters
  } = useCalculation();
  const { t } = useI18n();
  
  const [activeTab, setActiveTab] = useState(0); // 0 = ICE, 1 = EV

  
  const [iceBrand, setIceBrand] = useState(null);
  const [iceModel, setIceModel] = useState(null);
  const [evBrand, setEvBrand] = useState(null);
  const [evModel, setEvModel] = useState(null);

  useEffect(() => {
    if (selectedICE) {
      const brand = iceBrands.find(b => b.models.some(m => m.variants.some(v => v.id === selectedICE.id)));
      if (brand) {
        setIceBrand(brand);
        const model = brand.models.find(m => m.variants.some(v => v.id === selectedICE.id));
        if (model) setIceModel(model);
      }
    }
    if (selectedEV) {
      const brand = evBrands.find(b => b.models.some(m => m.variants.some(v => v.id === selectedEV.id)));
      if (brand) {
        setEvBrand(brand);
        const model = brand.models.find(m => m.variants.some(v => v.id === selectedEV.id));
        if (model) setEvModel(model);
      }
    }
  }, []);

  const canProceed = selectedICE && selectedEV;

  const handleNext = () => {
    if (canProceed) {
      setDefaultParameters(selectedICE, selectedEV);
      onNext();
    }
  };

  const renderICE = () => {
    if (!iceBrand) {
      return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
          <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase', marginBottom: '8px' }}>Marka Seçin</div>
          {iceBrands.map(brand => (
            <div key={brand.id} className="glass-card" style={{ padding: '16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', cursor: 'pointer' }} onClick={() => setIceBrand(brand)}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
                <img src={`https://www.google.com/s2/favicons?domain=${brand.logoDomain}&sz=128`} alt={brand.name} style={{ width: '24px', height: '24px', objectFit: 'contain' }} />
                <span style={{ fontSize: '16px', fontWeight: 600 }}>{brand.name}</span>
              </div>
              <ChevronRight size={16} color="var(--ds-text-tertiary)" />
            </div>
          ))}
        </div>
      );
    }
    if (!iceModel) {
      return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '8px' }}>
            <button onClick={() => setIceBrand(null)} style={{ color: 'var(--ds-accent)', fontSize: '14px', fontWeight: 500 }}>{t('back')}</button>
            <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase' }}>{t('selectModel')}</div>
          </div>
          {iceBrand.models.map(model => (
            <div key={model.id} className="glass-card" style={{ padding: '16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', cursor: 'pointer' }} onClick={() => setIceModel(model)}>
              <span style={{ fontSize: '16px', fontWeight: 600 }}>{model.name}</span>
              <ChevronRight size={16} color="var(--ds-text-tertiary)" />
            </div>
          ))}
        </div>
      );
    }
    return (
      <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '8px' }}>
          <button onClick={() => { setIceModel(null); setSelectedICE(null); }} style={{ color: 'var(--ds-accent)', fontSize: '14px', fontWeight: 500 }}>{t('back')}</button>
          <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase' }}>{t('selectVariant')}</div>
        </div>
        {iceModel.variants.map(variant => (
          <div key={variant.id} className="glass-card" style={{ padding: '16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', cursor: 'pointer', border: selectedICE?.id === variant.id ? '2px solid var(--ds-accent-warm)' : '1px solid var(--ds-surface-border)' }} onClick={() => {
            setSelectedICE(variant);
            setActiveTab(1);
          }}>
            <div>
              <div style={{ fontSize: '16px', fontWeight: 600 }}>{variant.engineLabel}</div>
              <div style={{ fontSize: '13px', color: 'var(--ds-text-secondary)', marginTop: '4px' }}>{variant.horsepower} HP • {variant.transmission}</div>
            </div>
            {selectedICE?.id === variant.id && <div style={{ width: '12px', height: '12px', borderRadius: '50%', background: 'var(--ds-accent-warm)' }} />}
          </div>
        ))}
      </div>
    );
  };

  const renderEV = () => {
    if (!evBrand) {
      return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
          <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase', marginBottom: '8px' }}>Marka Seçin</div>
          {evBrands.map(brand => (
            <div key={brand.id} className="glass-card" style={{ padding: '16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', cursor: 'pointer' }} onClick={() => setEvBrand(brand)}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
                <img src={`https://www.google.com/s2/favicons?domain=${brand.logoDomain}&sz=128`} alt={brand.name} style={{ width: '24px', height: '24px', objectFit: 'contain' }} />
                <span style={{ fontSize: '16px', fontWeight: 600 }}>{brand.name}</span>
              </div>
              <ChevronRight size={16} color="var(--ds-text-tertiary)" />
            </div>
          ))}
        </div>
      );
    }
    if (!evModel) {
      return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '8px' }}>
            <button onClick={() => setEvBrand(null)} style={{ color: 'var(--ds-accent)', fontSize: '14px', fontWeight: 500 }}>{t('back')}</button>
            <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase' }}>{t('selectModel')}</div>
          </div>
          {evBrand.models.map(model => (
            <div key={model.id} className="glass-card" style={{ padding: '16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', cursor: 'pointer' }} onClick={() => {
              setEvModel(model);
              if (model.variants.length === 1) setSelectedEV(model.variants[0]);
            }}>
              <span style={{ fontSize: '16px', fontWeight: 600 }}>{model.name}</span>
              <ChevronRight size={16} color="var(--ds-text-tertiary)" />
            </div>
          ))}
        </div>
      );
    }
    return (
      <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '8px' }}>
          <button onClick={() => { setEvModel(null); setSelectedEV(null); }} style={{ color: 'var(--ds-accent)', fontSize: '14px', fontWeight: 500 }}>{t('back')}</button>
          <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase' }}>{t('selectVariant')}</div>
        </div>
        {evModel.variants.map(variant => (
          <div key={variant.id} className="glass-card" style={{ padding: '16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', cursor: 'pointer', border: selectedEV?.id === variant.id ? '2px solid var(--ds-accent)' : '1px solid var(--ds-surface-border)' }} onClick={() => setSelectedEV(variant)}>
            <div>
              <div style={{ fontSize: '16px', fontWeight: 600 }}>{variant.engineLabel}</div>
              <div style={{ fontSize: '13px', color: 'var(--ds-text-secondary)', marginTop: '4px' }}>{variant.horsepower} HP • {variant.transmission}</div>
            </div>
            {selectedEV?.id === variant.id && <div style={{ width: '12px', height: '12px', borderRadius: '50%', background: 'var(--ds-accent)' }} />}
          </div>
        ))}
      </div>
    );
  };

  return (
    <div className="fade-in" style={{ padding: '32px 24px 120px 24px' }}>
      
      <div style={{ marginBottom: '24px', display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start' }}>
        <div>
          <h1 style={{ fontSize: '32px', fontWeight: 800, letterSpacing: '-1px' }}>{t('selectionTitle')}</h1>
          <p style={{ color: 'var(--ds-text-secondary)', fontSize: '15px', marginTop: '8px' }}>{t('selectionSubtitle')}</p>
        </div>
      </div>

      {/* Custom Tab Selector matching iOS segmented control */}
      <div style={{ display: 'flex', background: 'var(--ds-surface-raised)', borderRadius: '8px', padding: '2px', marginBottom: '24px' }}>
        <div 
          onClick={() => setActiveTab(0)}
          style={{ flex: 1, padding: '6px', textAlign: 'center', fontSize: '13px', fontWeight: 600, borderRadius: '6px', cursor: 'pointer', background: activeTab === 0 ? 'rgba(255,255,255,0.1)' : 'transparent', color: activeTab === 0 ? '#fff' : 'var(--ds-text-secondary)' }}
        >
          {selectedICE ? '✓ ' + t('iceVehicle') : t('iceVehicle')}
        </div>
        <div 
          onClick={() => setActiveTab(1)}
          style={{ flex: 1, padding: '6px', textAlign: 'center', fontSize: '13px', fontWeight: 600, borderRadius: '6px', cursor: 'pointer', background: activeTab === 1 ? 'rgba(255,255,255,0.1)' : 'transparent', color: activeTab === 1 ? '#fff' : 'var(--ds-text-secondary)' }}
        >
          {selectedEV ? '✓ ' + t('evVehicle') : t('evVehicle')}
        </div>
      </div>

      {activeTab === 0 ? renderICE() : renderEV()}

      {/* Floating Continue Button */}
      <div style={{ position: 'fixed', bottom: 0, left: 0, right: 0, padding: '24px', background: 'linear-gradient(to top, rgba(0,0,0,1) 0%, rgba(0,0,0,0) 100%)', pointerEvents: 'none', zIndex: 10 }}>
        <div style={{ maxWidth: '600px', margin: '0 auto', pointerEvents: 'auto' }}>
          <button 
            disabled={!canProceed}
            onClick={handleNext}
            style={{ width: '100%', padding: '16px', borderRadius: '14px', background: canProceed ? 'var(--ds-accent)' : 'var(--ds-surface-raised)', color: canProceed ? 'white' : 'var(--ds-text-tertiary)', fontSize: '16px', fontWeight: 700, display: 'flex', justifyContent: 'center', alignItems: 'center', gap: '8px', transition: 'all 0.3s' }}
          >
            {t('continueButton')} <ChevronRight size={20} />
          </button>
        </div>
      </div>

    </div>
  );
}
