import React from 'react';

export function ScoreRing({ score, evFavorable }) {
  const radius = 90;
  const stroke = 22;
  const normalizedRadius = radius - stroke * 2;
  const circumference = normalizedRadius * 2 * Math.PI;
  const strokeDashoffset = circumference - (score / 100) * circumference;

  const color = evFavorable ? "var(--ds-accent)" : "var(--ds-accent-warm)";

  return (
    <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '20px' }}>
      <div style={{ position: 'relative', width: radius * 2, height: radius * 2 }}>
        <svg height={radius * 2} width={radius * 2} style={{ transform: 'rotate(-90deg)', filter: `drop-shadow(0 0 16px ${evFavorable ? 'rgba(0,240,255,0.4)' : 'rgba(255,77,77,0.4)'})` }}>
          {/* Background Ring */}
          <circle
            stroke="var(--ds-surface-border-highlight)"
            fill="transparent"
            strokeWidth={stroke}
            r={normalizedRadius}
            cx={radius}
            cy={radius}
            opacity={0.3}
          />
          {/* Progress Ring */}
          <circle
            stroke={color}
            fill="transparent"
            strokeWidth={stroke}
            strokeLinecap="round"
            strokeDasharray={circumference + ' ' + circumference}
            style={{ strokeDashoffset, transition: 'stroke-dashoffset 1s cubic-bezier(0.2, 0.8, 0.2, 1)' }}
            r={normalizedRadius}
            cx={radius}
            cy={radius}
          />
        </svg>
        
        {/* Inner Text */}
        <div style={{
          position: 'absolute', top: 0, left: 0, width: '100%', height: '100%',
          display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center'
        }}>
          <div style={{ fontSize: '48px', fontWeight: 800, color: 'var(--ds-text-primary)', letterSpacing: '-2px', textShadow: `0 0 20px ${color}` }}>
            {Math.round(score)}%
          </div>
          <div style={{ fontSize: '13px', fontWeight: 600, color: 'var(--ds-text-secondary)', textTransform: 'uppercase', letterSpacing: '1px', marginTop: '-4px' }}>
            Uygunluk
          </div>
        </div>
      </div>
      
      <div style={{ fontSize: '20px', fontWeight: 800, color: color, letterSpacing: '-0.5px', textShadow: `0 0 12px ${color}` }}>
        {evFavorable ? "Elektrikli Araç Mantıklı" : "İçten Yanmalı Mantıklı"}
      </div>
    </div>
  );
}
