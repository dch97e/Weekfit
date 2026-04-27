/* global React, useLucide, Button, StepDots, Chip */
const { useState } = React;

const QUESTIONS = [
  {
    key: 'goal',
    title: '¿Cuál es tu objetivo?',
    sub: 'Esto nos ayuda a ajustar el plan.',
    options: ['Ponerme en forma', 'Ganar fuerza', 'Perder peso', 'Sentirme con más energía'],
    type: 'list',
  },
  {
    key: 'days',
    title: '¿Cuántos días por semana?',
    sub: 'Sé realista. Mejor pocos y constantes.',
    options: ['2', '3', '4', '5', '6'],
    type: 'pills',
  },
  {
    key: 'level',
    title: '¿Cuál es tu nivel?',
    sub: 'Sin juicio. Empezamos donde estás.',
    options: ['Estoy empezando', 'He entrenado antes', 'Entreno regularmente'],
    type: 'list',
  },
  {
    key: 'equipment',
    title: '¿Qué tienes a mano?',
    sub: 'Adaptamos los entrenos a tu equipo.',
    options: ['Solo mi cuerpo', 'Mancuernas o bandas', 'Gimnasio completo'],
    type: 'list',
  },
  {
    key: 'time',
    title: '¿Cuánto tiempo por sesión?',
    sub: 'Puedes cambiarlo más adelante.',
    options: ['20 min', '30 min', '45 min', '60 min'],
    type: 'pills',
  },
];

function OnboardingScreen({ onFinish }) {
  const [step, setStep] = useState(0);
  const [answers, setAnswers] = useState({});
  const q = QUESTIONS[step];
  useLucide([step]);

  const choose = (val) => setAnswers({ ...answers, [q.key]: val });
  const selected = answers[q.key];

  const next = () => {
    if (step === QUESTIONS.length - 1) onFinish(answers);
    else setStep(step + 1);
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%', padding: '12px 20px 24px', background: '#FAFAF7' }}>
      {/* Step indicator */}
      <div style={{ paddingTop: 8, paddingBottom: 24 }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 10 }}>
          <button onClick={() => step > 0 && setStep(step - 1)} style={{ background: 'transparent', border: 'none', padding: 4, cursor: 'pointer', opacity: step > 0 ? 1 : 0.3 }}>
            <i data-lucide="chevron-left" style={{ width: 24, height: 24, color: '#0E1014' }} />
          </button>
          <span style={{ font: '600 12px Inter', color: '#6B7079', textTransform: 'uppercase', letterSpacing: '0.06em' }}>
            {step + 1} de {QUESTIONS.length}
          </span>
          <span style={{ width: 24 }} />
        </div>
        <StepDots count={QUESTIONS.length} current={step} />
      </div>

      {/* Question */}
      <div style={{ marginBottom: 28 }}>
        <h1 style={{ font: '700 28px/1.15 Sora', color: '#0E1014', letterSpacing: '-0.02em', margin: 0, marginBottom: 8, textWrap: 'pretty' }}>{q.title}</h1>
        <p style={{ font: '400 16px/1.45 Inter', color: '#6B7079', margin: 0 }}>{q.sub}</p>
      </div>

      {/* Options */}
      <div style={{ flex: 1, display: 'flex', flexDirection: q.type === 'pills' ? 'row' : 'column', flexWrap: 'wrap', gap: 10 }}>
        {q.options.map(opt => {
          const isSel = selected === opt;
          if (q.type === 'pills') {
            return (
              <button key={opt} onClick={() => choose(opt)} style={{
                border: isSel ? '1.5px solid #0E1014' : '1.5px solid #DFE2E6',
                background: isSel ? '#0E1014' : '#fff',
                color: isSel ? '#fff' : '#2A2D33',
                padding: '14px 22px', borderRadius: 999,
                font: '600 15px Inter', cursor: 'pointer',
                minWidth: 64, transition: 'all 140ms cubic-bezier(.2,.8,.2,1)',
              }}>{opt}</button>
            );
          }
          return (
            <button key={opt} onClick={() => choose(opt)} style={{
              border: isSel ? '1.5px solid #0E1014' : '1.5px solid #DFE2E6',
              background: isSel ? '#F4FFE0' : '#fff',
              color: '#0E1014',
              padding: '18px 18px', borderRadius: 16,
              font: '600 16px Inter', cursor: 'pointer', textAlign: 'left',
              display: 'flex', alignItems: 'center', justifyContent: 'space-between',
              transition: 'all 140ms cubic-bezier(.2,.8,.2,1)',
            }}>
              <span>{opt}</span>
              {isSel && <i data-lucide="check" style={{ width: 20, height: 20, color: '#0E1014' }} />}
            </button>
          );
        })}
      </div>

      {/* Continue */}
      <div style={{ paddingTop: 16 }}>
        <Button variant="primary" disabled={!selected} onClick={next}>
          {step === QUESTIONS.length - 1 ? 'Crear mi plan' : 'Continuar'}
        </Button>
      </div>
    </div>
  );
}

window.OnboardingScreen = OnboardingScreen;
