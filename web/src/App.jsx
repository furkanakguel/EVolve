import React, { useState } from 'react';
import { CalculationProvider } from './store/CalculationStore';
import { I18nProvider, useI18n } from './store/I18nContext';
import { CarSelection } from './pages/CarSelection';
import { Mileage } from './pages/Mileage';
import { Results } from './pages/Results';
import { useCalculation } from './store/CalculationStore';

function LanguageSelector() {
  const { lang, changeLang } = useI18n();
  
  return (
    <div style={{ position: 'absolute', top: 16, right: 16, zIndex: 100 }}>
      <select 
        value={lang} 
        onChange={(e) => changeLang(e.target.value)}
        style={{ 
          background: 'var(--ds-surface-raised)', 
          color: 'var(--ds-text-primary)', 
          border: '1px solid var(--ds-surface-border)', 
          borderRadius: '20px', 
          padding: '6px 12px',
          fontSize: '13px',
          fontWeight: 600,
          outline: 'none',
          cursor: 'pointer'
        }}
      >
        <option value="tr">🇹🇷 TR</option>
        <option value="en">🇬🇧 EN</option>
        <option value="fr">🇫🇷 FR</option>
        <option value="es">🇪🇸 ES</option>
      </select>
    </div>
  );
}

function MainApp() {
  const [screen, setScreen] = useState('selection'); // selection, mileage, loading, results
  const { calculateResults } = useCalculation();
  const { t } = useI18n();

  const renderScreen = () => {
    switch (screen) {
      case 'selection':
        return <CarSelection onNext={() => setScreen('mileage')} />;
      case 'mileage':
        return <Mileage 
          onNext={() => {
            calculateResults();
            setScreen('loading');
            setTimeout(() => setScreen('results'), 2000);
          }} 
          onBack={() => setScreen('selection')}
        />;
      case 'loading':
        return (
          <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', height: '100vh' }}>
            <div style={{ width: 40, height: 40, border: '4px solid var(--ds-surface-border)', borderTopColor: 'var(--ds-accent)', borderRadius: '50%', animation: 'spin 1s linear infinite' }} />
            <div style={{ marginTop: 24, fontSize: '18px', fontWeight: 600, color: 'var(--ds-text-secondary)' }}>{t('loadingText1') || 'Hesaplanıyor...'}</div>
            <style>
              {`@keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }`}
            </style>
          </div>
        );
      case 'results':
        return <Results onBack={() => setScreen('mileage')} />;
      default:
        return null;
    }
  };

  return (
    <div style={{ maxWidth: '600px', margin: '0 auto', minHeight: '100vh', position: 'relative' }}>
      <LanguageSelector />
      {renderScreen()}
    </div>
  );
}

function App() {
  return (
    <I18nProvider>
      <CalculationProvider>
        <MainApp />
      </CalculationProvider>
    </I18nProvider>
  );
}

export default App;
