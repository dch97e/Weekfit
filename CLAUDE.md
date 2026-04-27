# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

**WeekFit** — AI-generated weekly workout plans. Flutter mobile app (iOS + Android + tablet).
Spanish primary, English secondary. Light theme only (MVP); architecture supports dark mode later.

The repo also contains a **design system** (HTML/CSS/JSX prototypes in `ui_kits/app/`, tokens in `colors_and_type.css`, SVG assets in `assets/`). The design system is the source of truth for all visual decisions.

## Commands

```bash
flutter pub get           # Get dependencies
flutter gen-l10n          # Regenerate localizations (after editing ARB files)
flutter run               # Run the app
flutter test              # Run all tests
flutter test test/unit/   # Run unit tests only
flutter test test/widget/ # Run widget tests only
flutter test test/navigation/ # Run navigation tests only
flutter test integration_test/ -d <device> # Run integration tests
dart analyze lib/         # Lint (flutter analyze has AOT issue on this SDK)
```

## Architecture

Clean architecture with 4 layers:

```
lib/
├── core/                  # Theme tokens, responsive utilities (no business logic)
│   ├── theme/             # AppColors, AppTypography, AppSpacing, AppRadius, AppShadows, AppDurations, AppTheme
│   └── responsive/        # Breakpoints, ResponsiveLayout, ContentConstraint
├── domain/                # Pure Dart — models + repository interfaces
│   ├── models/            # User, Profile, WeeklyPlan, WorkoutSession, SessionExercise, SessionFeedback
│   └── repositories/      # AuthRepository, PlanRepository, SessionRepository (abstract)
├── data/                  # Repository implementations
│   └── mock/              # MockAuthRepository, MockPlanRepository, MockSessionRepository
├── l10n/                  # Localization
│   ├── arb/               # app_es.arb (template), app_en.arb
│   └── generated/         # Auto-generated S class (flutter gen-l10n)
└── presentation/          # Flutter UI layer
    ├── navigation/        # AppRouter (go_router) — use AppRouter.create() for fresh instances
    ├── providers/          # ChangeNotifier providers: Auth, Plan, Session, Onboarding, Locale
    ├── widgets/            # Design system widgets: WfButton, WfCard, WfChip, WfTopBar, WfTabBar, etc.
    └── screens/            # welcome/, auth/, onboarding/, loading/, home/, session/, feedback/
```

**Dependencies flow:** `Presentation → Domain ← Data`. Core is shared across all layers.

**State management:** `provider` + `ChangeNotifier`.
**Navigation:** `go_router` via `AppRouter.create()` factory (returns fresh instance per use).
**Fonts:** `google_fonts` — Sora (display), Inter (body), JetBrains Mono (timers).

## Design System Tokens

All design tokens live in `lib/core/theme/` and map 1:1 from `colors_and_type.css`:

- **Colors:** `AppColors` — lime (Spark), orange (Ember), ink neutrals, semantic colors
- **Type:** `AppTypography` — display, h1-h3, body, bodyMedium, small, caption, button, overline, mono
- **Spacing:** `AppSpacing` — 4pt grid (space1=4 through space16=64), screenPadding=20, tapTarget=48
- **Radii:** `AppRadius` — xs=6, sm=10, md=16, lg=20, xl=28, pill=999
- **Shadows:** `AppShadows` — shadow1, shadow2, shadow3, shadowAccent (lime glow)
- **Motion:** `AppDurations` (fast/base/slow), `AppCurves` (easeOut/spring)

**Never hardcode colors, spacing, or typography values.** Always use token classes.

## Localization

- Template: `lib/l10n/arb/app_es.arb` (Spanish)
- English: `lib/l10n/arb/app_en.arb`
- Access via `S.of(context)!` after importing `package:fitai/l10n/generated/app_localizations.dart`
- Run `flutter gen-l10n` after editing ARB files (config in `l10n.yaml`)

## Responsive Strategy

- **Phone:** < 600dp shortest side. Default layout.
- **Tablet:** >= 600dp. Content constrained via `ContentConstraint` widget (max 840px). Spacing scaled 1.25x.
- Use `ResponsiveInfo.of(context)` to query device type.
- Use `ResponsiveLayout` widget for device-specific layouts.

## Key Constraints

- Dart SDK >= 3.11.0
- Lints: `package:flutter_lints/flutter.yaml`
- App copy is in Spanish (tú form). Sentence case everywhere, no ALL CAPS.
- Emoji used sparingly: 🔥 (streak), 💪 (effort), ✅ (completed), ⚡ (energy)
- Light theme only for MVP. Dark mode can be added via `AppTheme.dark` later.
- Mock data only — no backend. Repositories are abstract interfaces; swap implementations to connect real services.

## Testing

Tests organized by type in `test/`:
- `test/unit/` — models, validators, repositories, providers
- `test/widget/` — screen rendering, form validation, locale switching
- `test/navigation/` — route transitions
- `integration_test/` — full user flow

Test helper: `test/helpers.dart` provides `testApp()` wrapper with all providers, theme, and localization.
