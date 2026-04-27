# WeekFit App UI Kit

Mobile app (iOS + Android, Flutter) — interactive HTML/JSX recreation for design exploration.

## Files
- `index.html` — interactive click-thru prototype, default screen is the weekly plan
- `components.jsx` — shared primitives (`Button`, `Card`, `Chip`, `WeekProgress`, `SessionCard`, `TopBar`, `TabBar`, `StepDots`)
- `OnboardingScreen.jsx` — 5-step questionnaire
- `WeekPlanScreen.jsx` — main weekly overview
- `SessionDetailScreen.jsx` — single workout view with start CTA
- `FeedbackScreen.jsx` — 3-option post-session feedback
- `LoadingScreen.jsx` — AI generating-plan screen with rotating motivational copy

## Notes
- Built with React 18 + Babel inline JSX
- Wrapped in iOS frame (`ios_frame.jsx` starter) for accurate device chrome
- Imports tokens from `../../colors_and_type.css`
- Lucide icons via CDN
