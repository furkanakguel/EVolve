import React, { createContext, useContext, useState, useEffect } from 'react';
import { translations } from '../data/i18n';

const I18nContext = createContext();

export function I18nProvider({ children }) {
  const [lang, setLang] = useState('tr');

  useEffect(() => {
    const saved = localStorage.getItem('app_language');
    if (saved && translations[saved]) {
      setLang(saved);
    }
  }, []);

  const changeLang = (l) => {
    setLang(l);
    localStorage.setItem('app_language', l);
  };

  const t = (key, params = {}) => {
    let str = translations[lang]?.[key] || translations['tr']?.[key] || key;
    
    for (const [k, v] of Object.entries(params)) {
      str = str.replace(`{${k}}`, v);
    }
    return str;
  };

  return (
    <I18nContext.Provider value={{ lang, changeLang, t }}>
      {children}
    </I18nContext.Provider>
  );
}

export const useI18n = () => useContext(I18nContext);
