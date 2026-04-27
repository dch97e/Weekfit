/* global React */
const { useState: useLdState, useEffect: useLdEffect } = React;

const MESSAGES = [
  'Pequeños pasos, grandes cambios',
  'Lo importante es empezar',
  'Tu mejor versión, semana a semana',
  'Sin prisa, sin pausa',
  'Un día a la vez',
];

function LoadingScreen({ onDone }) {
  const [msgIdx, setMsgIdx] = useLdState(0);
  const [progress, setProgress] = useLdState(0);

  useLdEffect(() => {
    const t = setInterval(() => setMsgIdx(i => (i + 1) % MESSAGES.length), 1800);
    const p = setInterval(() => setProgress(v => Math.min(100, v + 2)), 80);
    return () => { clearInterval(t); clearInterval(p); };
  }, []);

  useLdEffect(() => {
    if (progress >= 100 && onDone) {
      const t = setTimeout(onDone, 600);
      return () => clearTimeout(t);
    }
  }, [progress]);

  return (
    <div style={{
      height: '100%',
      background: 'radial-gradient(ellipse at 50% 35%, #F4FFE0 0%, #FAFAF7 65%)',
      display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center',
      padding: '0 32px', gap: 32, position: 'relative', overflow: 'hidden',
    }}>
      {/* Pulsing mark */}
      <div style={{ position: 'relative', width: 120, height: 120 }}>
        <div style={{ position: 'absolute', inset: 0, borderRadius: 999, background: '#B8FF3C', opacity: 0.3, animation: 'pulse 1.6s ease-out infinite' }} />
        <div style={{ position: 'absolute', inset: 12, borderRadius: 999, background: '#B8FF3C', opacity: 0.5, animation: 'pulse 1.6s 0.4s ease-out infinite' }} />
        <div style={{ position: 'absolute', inset: 26, borderRadius: 24, background: '#0E1014', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
          <svg viewBox="0 0 64 64" width="44" height="44">
            <rect x="6"  y="14" width="6" height="36" rx="3" fill="#fff"/>
            <rect x="14" y="22" width="6" height="28" rx="3" fill="#fff"/>
            <rect x="22" y="30" width="6" height="20" rx="3" fill="#fff"/>
            <rect x="30" y="18" width="6" height="32" rx="3" fill="#B8FF3C"/>
            <rect x="38" y="30" width="6" height="20" rx="3" fill="#fff"/>
            <rect x="46" y="22" width="6" height="28" rx="3" fill="#fff"/>
            <rect x="54" y="14" width="6" height="36" rx="3" fill="#fff"/>
          </svg>
        </div>
      </div>

      <div style={{ textAlign: 'center', display: 'flex', flexDirection: 'column', gap: 8 }}>
        <h1 style={{ font: '700 26px Sora', letterSpacing: '-0.02em', color: '#0E1014', margin: 0 }}>Preparando tu semana…</h1>
        <p key={msgIdx} style={{
          font: '500 16px Inter', color: '#6B7079', margin: 0, minHeight: 24,
          animation: 'fade 1.8s ease-in-out',
        }}>{MESSAGES[msgIdx]}</p>
      </div>

      {/* Progress bar */}
      <div style={{ width: '100%', maxWidth: 240 }}>
        <div style={{ height: 6, background: '#ECEEF1', borderRadius: 999, overflow: 'hidden' }}>
          <div style={{ height: '100%', background: '#0E1014', width: `${progress}%`, borderRadius: 999, transition: 'width 80ms linear' }} />
        </div>
      </div>

      <style>{`
        @keyframes pulse { 0% { transform: scale(1); opacity: 0.5; } 100% { transform: scale(1.6); opacity: 0; } }
        @keyframes fade { 0% { opacity: 0; transform: translateY(4px); } 30% { opacity: 1; transform: none; } 80% { opacity: 1; } 100% { opacity: 0.7; } }
      `}</style>
    </div>
  );
}

window.LoadingScreen = LoadingScreen;
