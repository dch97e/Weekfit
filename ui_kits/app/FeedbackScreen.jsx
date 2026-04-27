/* global React, useLucide, Button */
const { useState: useFbState } = React;

function FeedbackScreen({ onSubmit, onBack }) {
  const [choice, setChoice] = useFbState(null);
  useLucide([choice]);

  const options = [
    { id: 'easy', emoji: '😌', label: 'Fácil', sub: 'Demasiado suave' },
    { id: 'right', emoji: '💪', label: 'En su punto', sub: 'Perfecto' },
    { id: 'hard', emoji: '🥵', label: 'Demasiado', sub: 'Subiste mucho' },
  ];

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', background: '#FAFAF7', padding: '12px 20px 24px' }}>
      <button onClick={onBack} style={{ background: 'transparent', border: 'none', padding: 8, cursor: 'pointer', alignSelf: 'flex-start', marginBottom: 8 }}>
        <i data-lucide="x" style={{ width: 24, height: 24, color: '#0E1014' }} />
      </button>

      {/* Celebratory mark */}
      <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 16, marginTop: 24, marginBottom: 36 }}>
        <div style={{ width: 84, height: 84, borderRadius: 999, background: '#B8FF3C', display: 'flex', alignItems: 'center', justifyContent: 'center', boxShadow: '0 8px 24px rgba(184,255,60,.5)' }}>
          <i data-lucide="check" style={{ width: 44, height: 44, color: '#0E1014', strokeWidth: 2.5 }} />
        </div>
        <div style={{ textAlign: 'center' }}>
          <h1 style={{ font: '700 28px Sora', letterSpacing: '-0.02em', color: '#0E1014', margin: 0 }}>¡Hecho!</h1>
          <p style={{ font: '400 16px Inter', color: '#6B7079', margin: '6px 0 0' }}>35 min · Buen trabajo</p>
        </div>
      </div>

      <div style={{ marginBottom: 16 }}>
        <h2 style={{ font: '600 18px Sora', color: '#0E1014', margin: 0 }}>¿Cómo te fue?</h2>
        <p style={{ font: '400 14px Inter', color: '#6B7079', margin: '4px 0 0' }}>La IA usa esto para ajustar tu próxima semana.</p>
      </div>

      <div style={{ display: 'flex', gap: 10, marginBottom: 24 }}>
        {options.map(o => {
          const sel = choice === o.id;
          return (
            <button key={o.id} onClick={() => setChoice(o.id)} style={{
              flex: 1,
              background: sel ? '#B8FF3C' : '#fff',
              border: sel ? '1.5px solid #0E1014' : '1.5px solid #DFE2E6',
              borderRadius: 16, padding: '18px 8px',
              display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6,
              cursor: 'pointer', transition: 'all 140ms cubic-bezier(.2,.8,.2,1)',
            }}>
              <span style={{ fontSize: 32 }}>{o.emoji}</span>
              <span style={{ font: '700 13px Inter', color: '#0E1014' }}>{o.label}</span>
              <span style={{ font: '500 11px Inter', color: '#6B7079' }}>{o.sub}</span>
            </button>
          );
        })}
      </div>

      <div style={{ flex: 1 }} />
      <Button variant="primary" disabled={!choice} onClick={() => onSubmit(choice)}>Guardar feedback</Button>
    </div>
  );
}

window.FeedbackScreen = FeedbackScreen;
