# WeekFit Design System

> AI-generated weekly workout plans. Mobile-first. Friendly, not hardcore.

## Product overview

**WeekFit** is a mobile app (iOS + Android, Flutter) that generates personalized weekly training plans through AI. The user answers 5 questions during onboarding and receives their week of workouts. The AI adjusts the plan each week based on the user's feedback (3-option scale: too easy / just right / too hard).

**Audience:** Adults 20–45, beginners to intermediate. People who want to get fit but feel intimidated by gym culture.

**Positioning:** Closer to Duolingo or Headspace than Nike Training Club. Friendly, encouraging, low-friction. Never aggressive.

**Key surfaces (MVP):**
- Onboarding (5-step questionnaire)
- Weekly plan (7-day overview with progress bar)
- Session card (pending / completed states)
- Post-session feedback (3-option scale)
- AI loading screen with motivational message

## Sources

> ⚠️ **No codebase, Figma file, or existing brand assets were provided.** This system was designed from scratch based on the written brief. All decisions below are opinionated proposals — please review and let me know what to evolve.

---

## Content fundamentals

**Language:** Spanish (primary). The app's audience and copy examples are in Spanish.

**Voice:** Cercano, claro, directo. Motivador sin agresividad. Like a friendly coach who believes in you, not a drill sergeant.

**Tú vs. usted:** Always **tú**. Informal and personal.

**I vs. you:** "Tú" framing for what the user does ("Tu semana", "¿Cómo te fue?"). First person plural ("Vamos", "Empezamos") for shared moments. Avoid "yo" from the app's voice — the AI is a coach, not a personality.

**Casing:** Sentence case everywhere. No ALL CAPS except small overlines/labels. Title Case is avoided — feels too corporate.

**Length:** Short. Most UI strings are 1–4 words. Onboarding questions are one short sentence. Motivational messages are 3–6 words.

**Emoji:** Used sparingly and intentionally as visual punctuation, not decoration. Approved set: 🔥 (streak), 💪 (effort), ✅ (completed), ⚡ (energy/quick session). Never in headlines. Never strung together.

**Punctuation:** Minimal. No exclamation marks except in genuine celebratory moments (session complete, week complete). Periods optional on single-line UI strings.

### Examples

| Context | Copy |
|---|---|
| Onboarding step | ¿Cuántos días por semana puedes entrenar? |
| Week header | Tu semana |
| Session card (pending) | Fuerza de tren superior · 35 min |
| Session card (done) | ¡Hecho! Buen trabajo |
| Feedback prompt | ¿Cómo te fue? |
| Feedback options | Demasiado fácil · En su punto · Demasiado |
| Loading | Preparando tu semana… |
| Loading sub | Pequeños pasos, grandes cambios |
| Empty state | Aún no tienes plan. Empezamos en 2 minutos. |
| Error | Algo no fue bien. Inténtalo otra vez. |

**Avoid:** "¡VAMOS!", "NO PAIN NO GAIN", "BEAST MODE", anything that sounds like a gym shout.
**Prefer:** "Buen ritmo", "Sigue así", "Un día a la vez".

---

## Visual foundations

### Color
- **Canvas:** warm off-white `#FAFAF7` — softer than pure white, less clinical
- **Ink:** near-black `#0E1014` for text — deep but not pure black
- **Primary accent — Spark (lime):** `#B8FF3C` — vivid, energetic, distinctive. Used on primary CTAs, completed-state fills, progress bar fill.
- **Secondary accent — Ember (orange):** `#FF6B35` — warmth, streaks, heat. Used for streak counter, motivational moments, never as a primary CTA color.
- **Semantics:** success green, warning amber, danger red — all warm-leaning, never neon.

### Type
- **Display: Sora** — geometric sans, friendly, modern. Used for headlines, screen titles, big numbers.
- **Body: Inter** — neutral and legible at all sizes.
- **Mono: JetBrains Mono** — for any timer/duration tabular displays.

⚠️ **Substitution:** Sora and Inter are loaded from Google Fonts as the closest available match to the brief's "modern and clean" requirement. If the brand has its own typeface, please share the font files and I'll swap them in.

### Spacing
4pt base scale. Screen padding is 20px. Cards have 16–20px internal padding. Tap targets are minimum 48px.

### Backgrounds
- Solid warm off-white (`--wf-canvas`) is the default everywhere.
- **No gradients as decoration.** A single subtle radial wash behind the loading-screen mascot is the only exception.
- **No background images** in chrome. Imagery only inside cards/illustrations where it earns the space.
- **No repeating patterns or textures.**

### Animation
- **Duration:** 140ms (micro), 220ms (default), 360ms (page transitions).
- **Easing:** `cubic-bezier(0.2, 0.8, 0.2, 1)` (smooth out) for most things; `cubic-bezier(0.34, 1.56, 0.64, 1)` (gentle spring) for celebratory moments — completed-session checkmark, streak increment.
- **No bounces on routine UI.** Springs are reserved for moments of progress.
- **Transitions, not animations:** fade + small Y translate (8–12px) for screen entry. No sliding-in side panels in the app.

### Hover / press states
- **Hover** (web preview only — app is touch): subtle background tint, no scale.
- **Press:** scale to `0.97` over 80ms with the smooth-out easing, then back. Background darkens by ~6%. NO color flash.
- **Disabled:** 40% opacity, no pointer events.

### Borders
- Most surfaces have **no border** — separation comes from a soft shadow or background contrast.
- Inputs have a 1px `--border-subtle` border that thickens to 1.5px in `--border-strong` on focus.
- Dividers are 1px `--wf-ink-100`.

### Shadows
Three-tier elevation system:
- `--shadow-1`: barely-there lift (chips, small interactive elements)
- `--shadow-2`: cards on canvas
- `--shadow-3`: floating sheets, modals
- `--shadow-accent`: lime-tinted glow on the primary CTA only — gives it presence without a gradient.

### Corner radii
Generous and consistent. Buttons are pills (`--radius-pill`). Cards are 16px. Big hero cards and bottom sheets are 20–28px. Inputs are 10px. Chips and badges are 6px.

### Cards
- White surface (`--bg-surface`)
- 16px radius
- `--shadow-2` (no border)
- 16–20px internal padding
- Completed-session card uses lime fill instead of white, with ink text on top.

### Transparency / blur
- Used **only** on the bottom-tab nav bar (frosted, backdrop-blur 20px, white at 80% opacity) and on the AI loading overlay.
- Otherwise everything is opaque.

### Imagery vibe
If/when illustrations or photos are added: warm, natural light, real bodies of all shapes — never gym posers, never extreme close-ups of muscles, never grayscale. Closer to Headspace's gentle illustration style than to athletic photography.

### Layout rules
- **Bottom tab bar** is fixed (4 tabs: Plan, Hoy, Progreso, Tú).
- **Top bar** has the screen title left-aligned and one optional action right-aligned. No back arrow on root screens.
- Lists are full-bleed with 20px outer padding; cards stack with 12px gaps.

---

## Iconography

**Approach:** A consistent line-icon system with 1.75px stroke, rounded caps, 24×24 viewBox. Friendly geometry, not technical.

**Implementation:** **Lucide Icons** ([lucide.dev](https://lucide.dev)) loaded from CDN. They match the brief perfectly — modern, rounded, free, comprehensive — and act as a stand-in until the brand commissions custom icons.

⚠️ **Substitution flagged:** No custom icon set was provided. Lucide is the closest match to the modern/clean direction. Recommend commissioning ~30 custom icons later for the most-used app actions (workout types, body parts, equipment) — those benefit most from custom illustration personality.

**Emoji:** Used sparingly as accents (🔥 streak, 💪 effort moments). Never as primary iconography. Never as bullets in lists.

**Unicode characters:** Avoid using `→` `•` `·` etc. as icons. Use Lucide's `arrow-right`, `circle`, etc.

**Logo / brand mark:** A wordmark + a "W" monogram (see `assets/logo-mark.svg` and `assets/logo-wordmark.svg`). The mark is a stylized "W" formed from 7 stacked bars representing the days of the week — directly encoding the product's core idea.

---

## Index

```
/
├── README.md                    ← you are here
├── SKILL.md                     ← agent skill manifest (Claude Code compatible)
├── colors_and_type.css          ← design tokens (CSS variables)
├── assets/
│   ├── logo-mark.svg            ← W monogram (7 bars)
│   ├── logo-wordmark.svg        ← full WeekFit wordmark
│   ├── logo-mark-on-lime.svg    ← mark on lime background
│   └── illustration-*.svg       ← decorative illustrations
├── preview/                     ← Design System tab cards
│   ├── colors-*.html
│   ├── type-*.html
│   ├── spacing-*.html
│   ├── component-*.html
│   └── brand-*.html
└── ui_kits/
    └── app/                     ← Mobile app UI kit (the only product surface)
        ├── README.md
        ├── index.html           ← interactive click-thru prototype
        ├── components.jsx       ← shared UI primitives (Button, Card, Chip, etc.)
        ├── OnboardingScreen.jsx
        ├── WeekPlanScreen.jsx
        ├── SessionDetailScreen.jsx
        ├── FeedbackScreen.jsx
        └── LoadingScreen.jsx
```

## Caveats

- All visual decisions are proposals — no existing brand assets were available.
- Sora + Inter are Google Fonts substitutions; replace with the real brand typeface when chosen.
- Lucide stands in for a custom icon set; recommend commissioning 20–30 custom icons later.
- The "W = 7 bars" logo concept is a proposal; happy to explore other directions.
- No marketing website kit was created (the brief mentions only the mobile app).
