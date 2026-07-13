import React from 'react';

export function GlassCard({ children, raised = false, className = "", style = {}, onClick = null }) {
  const baseClass = raised ? "glass-panel-raised" : "glass-panel";
  
  if (onClick) {
    return (
      <button 
        onClick={onClick} 
        className={`${baseClass} ${className}`}
        style={{ textAlign: 'left', width: '100%', cursor: 'pointer', outline: 'none', ...style }}
      >
        {children}
      </button>
    );
  }

  return (
    <div className={`${baseClass} ${className}`} style={{ ...style }}>
      {children}
    </div>
  );
}
