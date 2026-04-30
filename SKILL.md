---
name: weekfit-design
description: Use this skill to generate well-branded interfaces and assets for WeekFit/WeekFit, either for production Flutter code or throwaway prototypes/mocks. Contains essential design guidelines, color tokens, typography, and UI component specs for the Flutter app.
user-invocable: true
---

# WeekFit Design System — Flutter Edition

## Quick Reference

| Token | Value |
|---|---|
| **Brand** | WeekFit / WeekFit — planes de entrenamiento generados por IA, mobile-only (iOS + Android, Flutter) |
| **Audiencia** | 20–45 años, principiantes/intermedios, hispanohablantes |
| **Tono** | Cercano, claro, directo. Motivador sin agresividad. Más Duolingo/Headspace que Nike. |
| **Tema** | Light only (sin dark mode en MVP) |
| **Acento primario** | Lima `#B8FF3C` ("Spark") — CTAs primarios, estados completados |
| **Acento secundario** | Naranja `#FF6B35` ("Ember") — streaks, momentos motivacionales |
| **Tipografía** | Sora (display/títulos) + Inter (cuerpo) — via `google_fonts` |
| **Iconos** | `lucide_icons` package |
| **Stack** | Flutter 3.x + Riverpod + go_router + Supabase |

---

## Colores — `app_colors.dart`

```dart
abstract class AppColors {
  // Marca
  static const spark     = Color(0xFFB8FF3C); // Lima — CTA, completado
  static const ember     = Color(0xFFFF6B35); // Naranja — motivación, streaks
  static const sparkMuted = Color(0x1FB8FF3C); // Spark al 12% — fondos seleccionados

  // Neutros
  static const background     = Color(0xFFF9F9F9);
  static const surface        = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFF2F2F2);
  static const border         = Color(0xFFE4E4E4);

  // Texto
  static const textPrimary   = Color(0xFF0D0D0D);
  static const textSecondary = Color(0xFF6B6B6B);
  static const textDisabled  = Color(0xFFB0B0B0);

  // Semánticos
  static const error   = Color(0xFFE03E3E);
  static const success = spark;
  static const warning = ember;
}
```

---

## Tipografía — `app_text_styles.dart`

```dart
// Sora → display, títulos, headings
// Inter → cuerpo, labels, inputs

static final displayLarge   = GoogleFonts.sora(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary);
static final headlineMedium = GoogleFonts.sora(fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
static final titleLarge     = GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
static final titleMedium    = GoogleFonts.sora(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary);

static final bodyLarge      = GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
static final bodyMedium     = GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondary);
static final labelLarge     = GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
static final labelSmall     = GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary);
```

---

## Espaciado y formas

```dart
// Spacing scale (usar múltiplos de 4)
// xs:4  sm:8  md:16  lg:24  xl:32  xxl:48

// Border radius
const radiusSm = BorderRadius.circular(8);
const radiusMd = BorderRadius.circular(12);
const radiusLg = BorderRadius.circular(16);
const radiusXl = BorderRadius.circular(24);
const radiusFull = BorderRadius.circular(999); // chips, badges

// Sombra sutil para cards
const cardShadow = BoxShadow(
  color: Color(0x0A000000),
  blurRadius: 8,
  offset: Offset(0, 2),
);
```

---

## ThemeData completo

```dart
ThemeData buildTheme() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.light(
    primary: AppColors.spark,
    onPrimary: AppColors.textPrimary,    // texto negro sobre spark
    secondary: AppColors.ember,
    onSecondary: Colors.white,
    background: AppColors.background,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
    outline: AppColors.border,
    error: AppColors.error,
  ),
  scaffoldBackgroundColor: AppColors.background,
  fontFamily: GoogleFonts.inter().fontFamily,

  // Botón primario
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.spark,
      foregroundColor: AppColors.textPrimary,
      disabledBackgroundColor: AppColors.border,
      disabledForegroundColor: AppColors.textDisabled,
      minimumSize: const Size(double.infinity, 56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: AppTextStyles.labelLarge.copyWith(fontSize: 16),
      elevation: 0,
    ),
  ),

  // Botón outline (secundario)
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.textPrimary,
      side: const BorderSide(color: AppColors.border, width: 1.5),
      minimumSize: const Size(double.infinity, 56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: AppTextStyles.labelLarge.copyWith(fontSize: 16),
    ),
  ),

  // Inputs
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surfaceVariant,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.spark, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDisabled),
  ),
);
```

---

## Componentes UI — especificación

### PrimaryButton
```dart
// Fondo spark (#B8FF3C), texto negro, radius 16, alto 56, ancho completo.
// isLoading → CircularProgressIndicator negro centrado, mismas dimensiones.
// disabled → fondo border, texto disabled.

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  const PrimaryButton({required this.label, this.onPressed, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(width: 24, height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.textPrimary))
          : Text(label),
    );
  }
}
```

### SessionCard
```dart
// Card de sesión en la pantalla Home.
// PENDIENTE: fondo surface (blanco), borde border color, radius 16.
// COMPLETADA: fondo spark (#B8FF3C), sin borde, checkmark icon (Lucide check_circle).
// Contenido: nombre sesión (titleMedium), subtexto día + duración (bodyMedium).
// Toda la card es tappable → InkWell con splash oscuro.
// Sombra cardShadow en estado pendiente.
```

### OnboardingOption
```dart
// Chip seleccionable grande para opciones del onboarding.
// Sin seleccionar: borde border (1.5px), fondo surface, texto textPrimary.
// Seleccionado: borde spark (2px), fondo sparkMuted, texto textPrimary bold, icono check pequeño.
// Alto mínimo 56, ancho completo, radius 12, padding 16.
// Transición animada: AnimatedContainer 200ms.
```

### ExerciseRow
```dart
// Fila de ejercicio dentro de una sesión.
// Icono Lucide (Dumbbell o ActivitySquare) en fondo surfaceVariant, radius 8.
// Nombre (bodyLarge), chips de "3 × 12" y "60s descanso" (labelSmall, fondo surfaceVariant).
// COMPLETADO: fondo sparkMuted, icono Lucide CheckCircle2 en verde spark.
// Sin completar: normal.
```

### ProgressBar semanal
```dart
// Barra horizontal en Home. Fondo surfaceVariant, relleno spark. Radius full.
// Texto "X de Y sesiones" (bodyMedium) sobre o bajo la barra.
// AnimatedContainer para animación del progreso.
```

### StepIndicator (onboarding)
```dart
// 5 dots horizontales centrados.
// Paso completado: dot spark, radius full, size 8.
// Paso activo: dot spark más grande (12), con borde.
// Paso pendiente: dot border color, size 8.
// AnimatedContainer 200ms.
```

### FeedbackChip
```dart
// Chip grande para selección de feedback (Muy fácil / Justo / Muy difícil).
// Sin seleccionar: outline border, fondo surface.
// Seleccionado según valor:
//   muy_facil → fondo azul claro
//   justo → fondo sparkMuted
//   muy_dificil → fondo ember con opacity 0.12
// Emoji + texto (titleMedium), alto 72, radius 12.
```

---

## Patrones de pantalla

### Pantalla con scroll + botón fijo abajo
```dart
// Patrón estándar para onboarding, registro, etc.
Scaffold(
  body: SafeArea(
    child: Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: /* contenido */,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: PrimaryButton(label: 'Siguiente', onPressed: ...),
        ),
      ],
    ),
  ),
);
```

### Loading states con Riverpod
```dart
// Siempre usar AsyncValue.when en pantallas con datos remotos.
ref.watch(activePlanProvider).when(
  loading: () => const Center(child: CircularProgressIndicator(color: AppColors.spark)),
  error: (e, _) => ErrorStateWidget(message: 'No se pudo cargar el plan'),
  data: (plan) => /* contenido */,
);
```

---

## Reglas visuales

1. **El botón primario siempre es spark** (`#B8FF3C`), texto siempre negro. Nunca blanco sobre spark.
2. **Sin dark mode** en MVP. Solo light theme.
3. **Padding horizontal estándar:** 24px en todas las pantallas.
4. **Spacing vertical entre secciones:** 24px mínimo.
5. **Cards** siempre radius 16, sombra `cardShadow` sutil o sin sombra con borde `border`.
6. **Errores** siempre inline (bajo el campo), nunca solo en SnackBar para validaciones de formulario.
7. **Iconos** Lucide exclusivamente. Tamaño estándar 20–24px.
8. **Animaciones** suaves 150–250ms, curves `easeInOut`. No exageradas.
9. **Texto motivacional** usa Sora. Texto funcional/informativo usa Inter.
10. **Estado completado** siempre usa spark como color de fondo o acento — es el reward visual.

---

## Si se generan mocks HTML

Al crear prototipos HTML (no Flutter), usar:
- `@import url('https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&family=Inter:wght@400;500;600&display=swap')`
- Variables CSS: `--spark: #B8FF3C; --ember: #FF6B35; --bg: #F9F9F9; --surface: #FFF; --text: #0D0D0D; --text-2: #6B6B6B; --border: #E4E4E4;`
- Simular viewport móvil: `max-width: 390px; margin: auto;`
- Iconos: Lucide via CDN `https://unpkg.com/lucide@latest`
