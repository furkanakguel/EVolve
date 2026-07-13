import React from 'react';

export function PremiumButton({ children, onClick, disabled = false, className = "" }) {
  return (
    <button 
      onClick={onClick}
      disabled={disabled}
      className={`premium-button ${className}`}
    >
      {children}
    </button>
  );
}
