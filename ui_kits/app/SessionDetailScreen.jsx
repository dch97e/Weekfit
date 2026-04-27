/* global React, useLucide, Button, Chip, TopBar */

function SessionDetailScreen({ onBack, onStart }) {
  useLucide();
  const exercises = [
    { name: 'Press de banca con mancuernas', sets: '4 × 8', rest: '90s' },
    { name: 'Remo inclinado', sets: '4 × 10', rest: '60s' },
    { name: 'Press militar', sets: '3 × 10', rest: '60s' },
    { name: 'Curl de bíceps', sets: '3 × 12', rest: '45s' },
    { name: 'Extensión de tríceps', sets: '3 × 12', rest: '45s' },
    { name: 'Plancha', sets: '3 × 45s', rest: '30s' },
  ];

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', background: '#FAFAF7' }}>
      <TopBar title="" onBack={onBack} action={
        <button style={{ background: 'transparent', border: 'none', padding: 4, cursor: 'pointer' }}>
          <i data-lucide="more-horizontal" style={{ width: 24, height: 24, color: '#0E1014' }} />
        </button>
      } />

      <div style={{ flex: 1, overflowY: 'auto', padding: '0 20px 24px' }}>
        {/* Hero */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 12, marginBottom: 24 }}>
          <div style={{ display: 'flex', gap: 8 }}>
            <Chip variant="today">Hoy · Jueves</Chip>
            <Chip variant="outline">Intermedio</Chip>
          </div>
          <h1 style={{ font: '700 32px/1.1 Sora', letterSpacing: '-0.02em', color: '#0E1014', margin: 0, textWrap: 'pretty' }}>
            Fuerza tren superior
          </h1>
          <div style={{ display: 'flex', gap: 20, color: '#2A2D33', font: '500 14px Inter' }}>
            <span style={{ display: 'inline-flex', alignItems: 'center', gap: 6 }}>
              <i data-lucide="timer" style={{ width: 16, height: 16 }} /> 35 min
            </span>
            <span style={{ display: 'inline-flex', alignItems: 'center', gap: 6 }}>
              <i data-lucide="dumbbell" style={{ width: 16, height: 16 }} /> Mancuernas
            </span>
            <span style={{ display: 'inline-flex', alignItems: 'center', gap: 6 }}>
              <i data-lucide="flame" style={{ width: 16, height: 16 }} /> ~280 kcal
            </span>
          </div>
        </div>

        {/* Coach note */}
        <div style={{ background: '#F4FFE0', borderRadius: 16, padding: 14, display: 'flex', gap: 12, alignItems: 'flex-start', marginBottom: 24 }}>
          <div style={{ width: 32, height: 32, borderRadius: 999, background: '#0E1014', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
            <i data-lucide="sparkles" style={{ width: 16, height: 16, color: '#B8FF3C' }} />
          </div>
          <div style={{ font: '500 14px/1.45 Inter', color: '#0E1014', textWrap: 'pretty' }}>
            Subimos un poco la intensidad esta semana porque dijiste que la última te quedó corta. Tú puedes.
          </div>
        </div>

        {/* Exercises */}
        <h2 style={{ font: '600 18px Sora', color: '#0E1014', margin: '0 0 12px' }}>Ejercicios</h2>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
          {exercises.map((ex, i) => (
            <div key={i} style={{ background: '#fff', borderRadius: 14, padding: 14, display: 'flex', alignItems: 'center', gap: 14, boxShadow: '0 1px 2px rgba(14,16,20,.04)' }}>
              <div style={{ width: 28, height: 28, borderRadius: 999, background: '#ECEEF1', color: '#2A2D33', font: '700 13px Inter', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>{i + 1}</div>
              <div style={{ flex: 1 }}>
                <div style={{ font: '600 15px Inter', color: '#0E1014' }}>{ex.name}</div>
                <div style={{ font: '500 13px Inter', color: '#6B7079', marginTop: 2 }}>{ex.sets} · descanso {ex.rest}</div>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Sticky CTA */}
      <div style={{ padding: '12px 20px 32px', background: 'linear-gradient(to top, #FAFAF7 70%, transparent)' }}>
        <Button variant="primary" icon="play" onClick={onStart}>Empezar sesión</Button>
      </div>
    </div>
  );
}

window.SessionDetailScreen = SessionDetailScreen;
