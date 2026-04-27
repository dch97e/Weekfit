/* global React, useLucide, WeekProgress, SessionCard, TopBar, TabBar, Chip */
const { useState } = React;

const SESSIONS = [
  { day: 'Lun', date: 21, title: 'Cardio suave', meta: '28 min · Calentamiento', emoji: '🚶', state: 'done' },
  { day: 'Mar', date: 22, title: 'Fuerza tren inferior', meta: '40 min · Mancuernas', emoji: '🦵', state: 'done' },
  { day: 'Mié', date: 23, title: 'Movilidad', meta: '20 min · Sin equipo', emoji: '🧘', state: 'done' },
  { day: 'Jue', date: 24, title: 'Fuerza tren superior', meta: '35 min · Intermedio', emoji: '💪', state: 'today' },
  { day: 'Vie', date: 25, title: 'Descanso', meta: 'Día libre', emoji: '🌿', state: 'pending' },
  { day: 'Sáb', date: 26, title: 'Cardio largo', meta: '45 min · Al aire libre', emoji: '🏃', state: 'pending' },
  { day: 'Dom', date: 27, title: 'Descanso', meta: 'Día libre', emoji: '🌿', state: 'pending' },
];

function WeekPlanScreen({ onOpenSession, activeTab, onTabChange }) {
  useLucide();
  const dayStates = SESSIONS.map(s => s.state);
  const done = SESSIONS.filter(s => s.state === 'done').length;
  const total = SESSIONS.filter(s => s.state !== 'pending' || s.title !== 'Descanso').length;

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', background: '#FAFAF7' }}>
      <TopBar title="Tu semana" action={
        <div style={{ display: 'flex', alignItems: 'center', gap: 6, background: '#FF6B35', color: '#fff', padding: '6px 12px', borderRadius: 999, font: '700 13px Inter' }}>
          <span>🔥</span><span>3</span>
        </div>
      } />

      <div style={{ flex: 1, overflowY: 'auto', padding: '4px 20px 100px', display: 'flex', flexDirection: 'column', gap: 18 }}>
        {/* Hero progress card */}
        <div style={{ background: '#0E1014', borderRadius: 24, padding: 20, color: '#fff', display: 'flex', flexDirection: 'column', gap: 16 }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'baseline' }}>
            <div>
              <div style={{ font: '600 11px Inter', textTransform: 'uppercase', letterSpacing: '0.08em', opacity: 0.6 }}>Semana 4</div>
              <div style={{ font: '700 26px Sora', letterSpacing: '-0.01em', marginTop: 2 }}>3 de 5 hechas</div>
            </div>
            <div style={{ font: '700 36px/1 Sora', color: '#B8FF3C', letterSpacing: '-0.02em' }}>60%</div>
          </div>
          <div style={{ filter: 'invert(0)' }}>
            <div style={{ display: 'flex', gap: 6 }}>
              {dayStates.map((s, i) => (
                <div key={i} style={{ flex: 1, height: 8, borderRadius: 999,
                  background: s === 'done' ? '#B8FF3C' : s === 'today' ? '#fff' : 'rgba(255,255,255,0.15)' }} />
              ))}
            </div>
            <div style={{ display: 'flex', marginTop: 6 }}>
              {['L','M','X','J','V','S','D'].map((l, i) => (
                <span key={i} style={{ flex: 1, textAlign: 'center', font: '600 10px Inter', color: dayStates[i] === 'today' ? '#fff' : 'rgba(255,255,255,0.5)' }}>{l}</span>
              ))}
            </div>
          </div>
        </div>

        {/* Sessions list */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'baseline', padding: '0 4px' }}>
            <h2 style={{ font: '600 18px Sora', color: '#0E1014', margin: 0 }}>Sesiones</h2>
            <span style={{ font: '500 13px Inter', color: '#6B7079' }}>21 – 27 abril</span>
          </div>
          {SESSIONS.map((s, i) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
              <div style={{ width: 40, textAlign: 'center', flexShrink: 0 }}>
                <div style={{ font: '600 10px Inter', color: '#6B7079', textTransform: 'uppercase', letterSpacing: '0.05em' }}>{s.day}</div>
                <div style={{ font: '700 18px Sora', color: s.state === 'today' ? '#0E1014' : '#2A2D33' }}>{s.date}</div>
              </div>
              <div style={{ flex: 1 }}>
                <SessionCard title={s.title} meta={s.meta} emoji={s.emoji} state={s.state} onClick={s.state === 'today' ? onOpenSession : undefined} />
              </div>
            </div>
          ))}
        </div>

        <div style={{ font: '500 13px Inter', color: '#6B7079', textAlign: 'center', padding: '8px 16px', textWrap: 'pretty' }}>
          La IA ajustará tu próxima semana según cómo te sientas.
        </div>
      </div>

      <TabBar active={activeTab} onChange={onTabChange} />
    </div>
  );
}

window.WeekPlanScreen = WeekPlanScreen;
