/* global React */
const { useState } = React;

// ---------- Icon ----------
const Icon = ({ name, size = 24, stroke = 1.75, color = 'currentColor', style }) => (
  <i data-lucide={name} style={{ width: size, height: size, color, ...style }} data-stroke-width={stroke} />
);

// Re-render lucide icons after React updates
function useLucide(deps = []) {
  React.useEffect(() => {
    if (window.lucide) window.lucide.createIcons({ attrs: { 'stroke-width': 1.75 } });
  }, deps);
}

// ---------- Button ----------
const Button = ({ variant = 'primary', children, onClick, full = true, disabled, icon }) => {
  const styles = {
    primary: { background: '#B8FF3C', color: '#0E1014', boxShadow: '0 8px 24px rgba(184,255,60,.4)' },
    secondary: { background: '#0E1014', color: '#fff' },
    ghost: { background: 'transparent', color: '#0E1014', border: '1.5px solid #0E1014' },
  }[variant];
  return (
    <button
      onClick={disabled ? undefined : onClick}
      style={{
        ...styles,
        border: styles.border || 'none',
        padding: '15px 28px',
        borderRadius: 999,
        font: '600 16px Inter, sans-serif',
        cursor: disabled ? 'not-allowed' : 'pointer',
        opacity: disabled ? 0.4 : 1,
        width: full ? '100%' : 'auto',
        display: 'inline-flex',
        alignItems: 'center',
        justifyContent: 'center',
        gap: 8,
        transition: 'transform 80ms cubic-bezier(.2,.8,.2,1)',
      }}
      onMouseDown={e => e.currentTarget.style.transform = 'scale(0.97)'}
      onMouseUp={e => e.currentTarget.style.transform = 'scale(1)'}
      onMouseLeave={e => e.currentTarget.style.transform = 'scale(1)'}
    >
      {icon && <Icon name={icon} size={18} />}
      {children}
    </button>
  );
};

// ---------- Card ----------
const Card = ({ children, style, onClick, accent }) => (
  <div onClick={onClick} style={{
    background: accent ? '#B8FF3C' : '#fff',
    borderRadius: 16,
    padding: 16,
    boxShadow: accent ? 'none' : '0 4px 12px rgba(14,16,20,.06), 0 2px 4px rgba(14,16,20,.04)',
    cursor: onClick ? 'pointer' : 'default',
    ...style,
  }}>{children}</div>
);

// ---------- Chip ----------
const Chip = ({ children, variant = 'neutral', selected }) => {
  const variants = {
    neutral:   { bg: '#ECEEF1', fg: '#2A2D33' },
    success:   { bg: '#E8F8EE', fg: '#1A6B43' },
    danger:    { bg: '#FCE6E4', fg: '#8A211B' },
    warning:   { bg: '#FEF5E0', fg: '#7A5510' },
    today:     { bg: '#0E1014', fg: '#fff' },
    selected:  { bg: '#0E1014', fg: '#fff' },
    outline:   { bg: 'transparent', fg: '#2A2D33', border: '1px solid #DFE2E6' },
  };
  const v = variants[selected ? 'selected' : variant];
  return (
    <span style={{
      background: v.bg, color: v.fg, border: v.border || 'none',
      padding: '6px 12px', borderRadius: 6, font: '600 12px Inter, sans-serif',
      textTransform: 'uppercase', letterSpacing: '0.04em', display: 'inline-flex',
      alignItems: 'center', gap: 6, whiteSpace: 'nowrap',
    }}>{children}</span>
  );
};

// ---------- WeekProgress ----------
const WeekProgress = ({ days = [] }) => {
  // days = ['done', 'done', 'done', 'today', 'pending', 'pending', 'pending']
  const labels = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  const colors = { done: '#B8FF3C', today: '#0E1014', pending: '#ECEEF1' };
  return (
    <div>
      <div style={{ display: 'flex', gap: 8 }}>
        {days.map((s, i) => (
          <div key={i} style={{ flex: 1, height: 10, background: colors[s], borderRadius: 999 }} />
        ))}
      </div>
      <div style={{ display: 'flex', marginTop: 6 }}>
        {labels.map((l, i) => (
          <span key={i} style={{ flex: 1, textAlign: 'center', font: '600 10px Inter, sans-serif', color: days[i] === 'today' ? '#0E1014' : '#6B7079' }}>{l}</span>
        ))}
      </div>
    </div>
  );
};

// ---------- StepDots ----------
const StepDots = ({ count, current }) => (
  <div style={{ display: 'flex', gap: 6 }}>
    {Array.from({ length: count }).map((_, i) => (
      <div key={i} style={{ flex: 1, height: 4, background: i <= current ? '#0E1014' : '#ECEEF1', borderRadius: 999, transition: 'background 220ms cubic-bezier(.2,.8,.2,1)' }} />
    ))}
  </div>
);

// ---------- SessionCard ----------
const SessionCard = ({ title, meta, emoji = '💪', state = 'pending', onClick }) => {
  const isDone = state === 'done';
  const isToday = state === 'today';
  return (
    <Card accent={isDone} onClick={onClick} style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
      <div style={{
        width: 48, height: 48, borderRadius: 12,
        background: isDone ? 'rgba(14,16,20,0.12)' : '#F4FFE0',
        display: 'flex', alignItems: 'center', justifyContent: 'center',
        fontSize: 22, color: '#0E1014', fontWeight: 700,
      }}>{isDone ? '✓' : emoji}</div>
      <div style={{ flex: 1, display: 'flex', flexDirection: 'column', gap: 2 }}>
        <div style={{ font: '600 16px Inter, sans-serif', color: '#0E1014' }}>{title}</div>
        <div style={{ font: '500 13px Inter, sans-serif', color: isDone ? 'rgba(14,16,20,0.7)' : '#6B7079' }}>{meta}</div>
      </div>
      {isToday && <Chip variant="today">Hoy</Chip>}
      {!isDone && !isToday && <Icon name="chevron-right" size={20} color="#B5B9C0" />}
    </Card>
  );
};

// ---------- TopBar ----------
const TopBar = ({ title, action, onBack }) => (
  <div style={{
    padding: '12px 20px 8px',
    display: 'flex', alignItems: 'center', justifyContent: 'space-between',
    minHeight: 52,
  }}>
    <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
      {onBack && (
        <button onClick={onBack} style={{ background: 'transparent', border: 'none', padding: 4, cursor: 'pointer', display: 'flex' }}>
          <Icon name="chevron-left" size={26} color="#0E1014" />
        </button>
      )}
      <div style={{ font: '700 22px Sora, sans-serif', color: '#0E1014', letterSpacing: '-0.01em' }}>{title}</div>
    </div>
    {action}
  </div>
);

// ---------- TabBar ----------
const TabBar = ({ active, onChange }) => {
  const tabs = [
    { id: 'plan', label: 'Plan', icon: 'layout-grid' },
    { id: 'today', label: 'Hoy', icon: 'circle-dot' },
    { id: 'progress', label: 'Progreso', icon: 'trending-up' },
    { id: 'you', label: 'Tú', icon: 'user-round' },
  ];
  return (
    <div style={{
      position: 'absolute', bottom: 0, left: 0, right: 0,
      background: 'rgba(255,255,255,0.85)',
      backdropFilter: 'blur(20px)', WebkitBackdropFilter: 'blur(20px)',
      borderTop: '1px solid #DFE2E6',
      display: 'flex', justifyContent: 'space-around', alignItems: 'center',
      paddingTop: 8, paddingBottom: 24,
      zIndex: 10,
    }}>
      {tabs.map(t => (
        <button key={t.id} onClick={() => onChange(t.id)} style={{
          background: 'transparent', border: 'none', cursor: 'pointer',
          display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 3,
          color: active === t.id ? '#0E1014' : '#6B7079',
          padding: '4px 12px',
        }}>
          <Icon name={t.icon} size={22} />
          <span style={{ font: active === t.id ? '700 10px Inter' : '500 10px Inter, sans-serif' }}>{t.label}</span>
        </button>
      ))}
    </div>
  );
};

// Expose globals
Object.assign(window, { Icon, useLucide, Button, Card, Chip, WeekProgress, StepDots, SessionCard, TopBar, TabBar });
