# WeekFit — Funcional de backend

Documento derivado del front actual (`lib/`). Especifica todo lo que el backend debe ofrecer para soportar las pantallas y flujos ya implementados, sin asumir tecnología concreta. La capa `data` del front es el contrato: cualquier implementación real debe poder cumplirlo sustituyendo los `Mock*Repository`.

---

## 1. Contexto y alcance

WeekFit genera planes de entrenamiento semanales personalizados con IA. El usuario:

1. Se registra o inicia sesión.
2. Responde 5 preguntas de onboarding (nivel, objetivo, días/semana, duración por sesión, equipamiento + limitaciones).
3. Recibe un plan semanal con N sesiones (N = días/semana).
4. Cada sesión contiene M ejercicios con series, repeticiones, descanso, descripción y orden.
5. Marca cada sesión como completada y da feedback (muy fácil / justo / muy difícil + comentario opcional).
6. El feedback alimenta la generación de la **siguiente** semana.

El backend debe cubrir: autenticación, persistencia de perfil, generación IA de planes, persistencia de progreso, persistencia de feedback y adaptación del siguiente plan.

---

## 2. Modelo de dominio

### 2.1 Entidades

#### `AuthUser`
| Campo | Tipo | Notas |
|---|---|---|
| `id` | UUID/string | Identificador interno |
| `email` | string | Único, lowercase, máx 254 |
| `nombre` | string | 1..80 caracteres |

#### `UserProfile`
| Campo | Tipo | Notas |
|---|---|---|
| `userId` | UUID/string | FK a `AuthUser`. Único (1:1) |
| `nivel` | enum `Nivel` | |
| `objetivo` | enum `Objetivo` | |
| `diasPorSemana` | int | 2..5 |
| `duracionSesion` | int (min) | 30, 45 o 60 |
| `equipamiento` | enum `Equipamiento` | |
| `limitaciones` | string? | Texto libre, máx 500. Lesiones/molestias |

El perfil se crea/actualiza tras el onboarding. Cada cambio invalida el plan activo y obliga a regenerar.

#### `WeeklyPlan`
| Campo | Tipo | Notas |
|---|---|---|
| `id` | UUID | |
| `userId` | UUID | FK |
| `semanaNumero` | int | 1, 2, 3… correlativo por usuario |
| `fechaInicio` | DateTime | Lunes ISO de la semana |
| `fechaFin` | DateTime | Domingo ISO |
| `sessions` | List<Session> | Tamaño = `diasPorSemana` del perfil |

Reglas:
- Solo **un plan activo** por usuario en un momento dado.
- Al cerrar la semana (fechaFin pasada o todas las sessions completadas + feedback), se archiva y se genera el siguiente.

#### `Session`
| Campo | Tipo | Notas |
|---|---|---|
| `id` | UUID | |
| `weeklyPlanId` | UUID | FK |
| `nombre` | string | Ej. "Tren superior" |
| `diaNumero` | int | 1..7 (lunes..domingo) |
| `diaNombre` | string | "Lunes"…"Domingo" en español |
| `duracionEstimadaMin` | int | Cercano a `UserProfile.duracionSesion` |
| `estado` | enum `SessionEstado` | `pendiente` por defecto |
| `exercises` | List<Exercise> | Mínimo 3, típico 5–6 |

#### `Exercise`
| Campo | Tipo | Notas |
|---|---|---|
| `id` | UUID | |
| `sessionId` | UUID | FK |
| `nombre` | string | Ej. "Press de banca con mancuernas" |
| `descripcion` | string | Técnica clave en 1 frase, máx 200 |
| `series` | int | 1..10 |
| `repeticiones` | int | 1..60 (si es isométrico, segundos) |
| `descansoSegundos` | int | 0..180 |
| `orden` | int | 1..N dentro de la sesión |
| `completado` | bool | Estado **de cliente** dentro de una sesión activa. No persiste en backend (ver §6.3) |

#### `SessionFeedback`
| Campo | Tipo | Notas |
|---|---|---|
| `sessionId` | UUID | FK. Único por sesión: 1 feedback por sesión |
| `valoracion` | enum `Valoracion` | |
| `comentario` | string? | Texto libre, máx 500 |
| `creadoEn` | DateTime | Server-side |

### 2.2 Enumeraciones

| Enum | Valores | Notas |
|---|---|---|
| `Nivel` | `principiante`, `intermedio` | |
| `Objetivo` | `perderGrasa`, `ganarMusculo`, `mantenerse` | |
| `Equipamiento` | `sinEquipo`, `mancuernas`, `gimnasio` | |
| `SessionEstado` | `pendiente`, `completada` | Solo transición pendiente → completada |
| `Valoracion` | `muyFacil`, `justo`, `muyDificil` | Influye en siguiente plan |

Convención de serialización: **camelCase** en wire (alineado con freezed/json_serializable). Los enums viajan como string del valor (`"perderGrasa"`).

### 2.3 Relaciones

```
AuthUser 1 ── 1 UserProfile
AuthUser 1 ── * WeeklyPlan
WeeklyPlan 1 ── * Session
Session 1 ── * Exercise
Session 1 ── 0..1 SessionFeedback
```

---

## 3. Casos de uso

Los repositorios del front (`AuthRepository`, `ProfileRepository`, `PlanRepository`) marcan exactamente los casos de uso que el backend debe cubrir.

### 3.1 Autenticación

#### CU-A1 · Registro
- **Input**: email, password, nombre.
- **Validación**: email con formato, password ≥ 8, nombre ≥ 1.
- **Salida**: `AuthUser` + tokens de sesión.
- **Errores**: email ya registrado (409), validación (422).

#### CU-A2 · Inicio de sesión
- **Input**: email, password.
- **Salida**: `AuthUser` + tokens.
- **Errores**: credenciales inválidas (401), cuenta bloqueada (423).

#### CU-A3 · Cierre de sesión
- **Input**: token actual.
- **Efecto**: invalidar refresh token.
- **Salida**: 204.

#### CU-A4 · Obtener usuario autenticado
- **Input**: token.
- **Salida**: `AuthUser` o 401 si no hay sesión válida.
- **Uso en front**: en arranque, para decidir redirección (welcome vs home).

#### CU-A5 · Refresh de sesión *(no usado en mock, pero requerido en producción)*
- **Input**: refresh token.
- **Salida**: nuevo access token (+ rotación de refresh).
- Imprescindible para mantener `currentUserProvider` válido entre arranques.

### 3.2 Perfil

#### CU-P1 · Guardar perfil
- **Input**: `UserProfile` completo.
- **Reglas**:
  - Si ya existe perfil → upsert (idempotente por `userId`).
  - Si los campos generadores cambian (nivel, objetivo, dias, duracion, equipamiento, limitaciones) → marcar plan activo como **stale** y regenerar.
- **Salida**: `UserProfile` persistido.

#### CU-P2 · Obtener perfil
- **Input**: userId (implícito en token).
- **Salida**: `UserProfile` o `null`.
- **Uso en front**: hidratar onboarding si vuelve sin completar plan.

### 3.3 Plan

#### CU-G1 · Generar plan
- **Trigger**: post-onboarding (CU-P1) o cierre de semana con feedback (CU-G3 + CU-F1).
- **Entrada al generador**:
  - `UserProfile` actual.
  - Historial de feedback de la última semana (si existe).
- **Salida**: nuevo `WeeklyPlan` activo.
- **Comportamiento esperado del generador**:
  - Distribuir `diasPorSemana` sesiones a lo largo de la semana evitando dos cargas iguales consecutivas (ej. 3 días → L/M/V; 4 → L/M/J/S).
  - Cada sesión cubre `duracionSesion ± 5 min` reales (suma de series·rep·descanso ajustada).
  - Selección de ejercicios según `objetivo` + `equipamiento`, evitando los grupos musculares afectados por `limitaciones`.
  - Si la última semana fue `muyFacil` → progresión: +1 serie / +2 reps / -10s descanso, o ejercicios más exigentes.
  - Si fue `muyDificil` → regresión: -1 serie / -2 reps / +15s descanso o ejercicios más simples.
  - Si fue `justo` → mismo nivel con micro-variación para evitar estancamiento.
- **Latencia objetivo**: < 5s en p95. El front muestra spinner durante 2s y luego redirige; el backend debe garantizar la generación en background o síncrona con timeout claro.

#### CU-G2 · Obtener plan activo
- **Input**: userId.
- **Salida**: `WeeklyPlan` con todas sus `sessions` y `exercises`.
- **Reglas**:
  - Si no hay plan activo y hay perfil → 404 con código `no_active_plan` (front lo trata como “genera uno”).
  - Si no hay perfil → 404 con código `profile_required`.
- **Caché**: respuesta puede cachearse por usuario (TTL corto, invalidar en CU-G3 y CU-G4).

#### CU-G3 · Marcar sesión completada
- **Input**: `sessionId`.
- **Reglas**:
  - Solo el dueño puede.
  - Idempotente: marcar dos veces no falla.
  - No se puede marcar pendiente otra vez.
  - Si todas las sesiones del plan quedan completadas y todas tienen feedback → cerrar plan y disparar CU-G1.
- **Salida**: `Session` actualizada.

#### CU-G4 · Enviar feedback de sesión
- **Input**: `SessionFeedback`.
- **Reglas**:
  - Una sesión puede tener **un** feedback. Reenviar reemplaza.
  - La sesión debe estar en estado `completada`. Si no, 409.
  - Persiste para alimentar al generador.
- **Salida**: `SessionFeedback` persistido.

---

## 4. Contrato HTTP (REST)

Convenciones:
- Base URL: `/v1`
- JSON UTF-8.
- Bodies en camelCase.
- Fechas ISO 8601 UTC.
- Auth: `Authorization: Bearer <access_token>` salvo en endpoints públicos.

### 4.1 Auth

#### `POST /v1/auth/sign-up`
Request:
```json
{ "email": "carlos@weekfit.app", "password": "********", "nombre": "Carlos" }
```
Response 201:
```json
{
  "user": { "id": "uuid", "email": "carlos@weekfit.app", "nombre": "Carlos" },
  "accessToken": "jwt",
  "refreshToken": "opaque",
  "expiresIn": 3600
}
```
Errores: 409 `email_in_use`, 422 `validation`.

#### `POST /v1/auth/sign-in`
Request:
```json
{ "email": "carlos@weekfit.app", "password": "********" }
```
Response 200: igual a sign-up.
Errores: 401 `invalid_credentials`.

#### `POST /v1/auth/sign-out`
Headers: `Authorization`. Response 204.

#### `GET /v1/auth/me`
Headers: `Authorization`. Response 200:
```json
{ "id": "uuid", "email": "...", "nombre": "..." }
```
Errores: 401.

#### `POST /v1/auth/refresh`
Request:
```json
{ "refreshToken": "opaque" }
```
Response 200: nuevos `accessToken` + `refreshToken`.

### 4.2 Perfil

#### `GET /v1/profile`
Response 200:
```json
{
  "userId": "uuid",
  "nivel": "principiante",
  "objetivo": "perderGrasa",
  "diasPorSemana": 3,
  "duracionSesion": 45,
  "equipamiento": "mancuernas",
  "limitaciones": "Lesión leve en hombro derecho"
}
```
Response 404 `profile_not_found`.

#### `PUT /v1/profile`
Idempotente. Crea o reemplaza el perfil del usuario autenticado.
Request: mismo cuerpo que GET (sin `userId`, se infiere del token).
Response 200: perfil persistido.
Side effect: invalida `WeeklyPlan` activo si el contenido relevante cambia.
Errores: 422 `validation`.

### 4.3 Plan

#### `POST /v1/plans/generate`
Genera (o regenera) el plan activo a partir del perfil + feedback histórico.
Response 200: `WeeklyPlan` completo.
Errores: 409 `profile_required`, 503 `generator_unavailable`.

#### `GET /v1/plans/active`
Response 200:
```json
{
  "id": "uuid",
  "semanaNumero": 1,
  "fechaInicio": "2025-04-28",
  "fechaFin": "2025-05-04",
  "sessions": [
    {
      "id": "uuid",
      "nombre": "Tren superior",
      "diaNumero": 1,
      "diaNombre": "Lunes",
      "duracionEstimadaMin": 45,
      "estado": "completada",
      "exercises": [
        {
          "id": "uuid",
          "sessionId": "uuid",
          "nombre": "Press de banca con mancuernas",
          "descripcion": "Tumbado boca arriba, baja las mancuernas al pecho…",
          "series": 4,
          "repeticiones": 10,
          "descansoSegundos": 60,
          "orden": 1
        }
      ]
    }
  ]
}
```
Errores: 404 `no_active_plan`, 404 `profile_required`.

#### `POST /v1/sessions/{sessionId}/complete`
Marca completada. Idempotente.
Response 200: `Session` actualizada.
Errores: 403 (no es dueño), 404 (no existe).

#### `POST /v1/sessions/{sessionId}/feedback`
Crea o reemplaza el feedback.
Request:
```json
{ "valoracion": "justo", "comentario": "Las zancadas se me hicieron duras" }
```
Response 200:
```json
{
  "sessionId": "uuid",
  "valoracion": "justo",
  "comentario": "...",
  "creadoEn": "2025-04-30T18:42:11Z"
}
```
Errores: 409 `session_not_completed`, 422 `validation`.

---

## 5. Errores

Todas las respuestas de error siguen el formato:
```json
{ "error": { "code": "snake_case_code", "message": "Mensaje legible en español" } }
```

Mapeo `Failure` (front) ↔ HTTP:

| Failure (Dart) | Códigos típicos | HTTP |
|---|---|---|
| `AuthFailure` | `invalid_credentials`, `email_in_use`, `unauthorized` | 401, 409 |
| `ValidationFailure` | `validation` | 422 |
| `NetworkFailure` | timeout/red — no lo emite el server | n/a |
| `PlanFailure` | `profile_required`, `no_active_plan`, `session_not_completed`, `generator_unavailable` | 404, 409, 503 |

El front muestra `Failure.message` directamente. Mantener mensajes en español, sin códigos técnicos en el `message`.

---

## 6. Reglas de negocio

### 6.1 Plan único activo
Un usuario tiene como máximo un `WeeklyPlan` con flag `activo=true`. El cierre semanal mueve el plan a histórico (`activo=false`) y crea uno nuevo.

### 6.2 Cierre de semana
Disparadores que cierran la semana actual y generan la siguiente:
1. Todas las `sessions` con `estado=completada` **y** todas con feedback registrado.
2. `fechaFin` < hoy (aunque queden sesiones sin completar — se archiva igual).

### 6.3 Estado `completado` de Exercise
Es **estado de cliente** durante la sesión activa: el front lo usa para la lista marcable y el progreso. No se sincroniza por ejercicio. Solo persiste el estado a nivel de `Session`.

> Si en el futuro se quiere historial granular, añadir `POST /v1/exercises/{id}/check` con payload `{ completado: bool }`. Hoy no se necesita.

### 6.4 Adaptación por feedback
La generación toma como entrada la **media ponderada** de las valoraciones de la última semana:
- Si > 60% es `muyFacil` → progresar.
- Si > 60% es `muyDificil` → regresar.
- En otro caso → mantener con micro-variación.
- Los `comentario` se concatenan como contexto adicional para el prompt del modelo.

### 6.5 Reasignación de día
El front no permite reordenar sesiones. El backend **no** debe ofrecer reasignación de día por ahora.

### 6.6 Idempotencia
- `PUT /v1/profile`, `POST /v1/sessions/:id/complete` y `POST /v1/sessions/:id/feedback` son idempotentes.
- `POST /v1/plans/generate` no lo es: cada llamada debería sustituir el plan activo. Aceptable mientras el front lo dispara solo en transiciones controladas.

---

## 7. Validación

| Campo | Regla |
|---|---|
| `email` | RFC 5322, lower-case, ≤ 254 |
| `password` | ≥ 8 caracteres |
| `nombre` | 1..80 |
| `diasPorSemana` | ∈ {2,3,4,5} |
| `duracionSesion` | ∈ {30,45,60} |
| `nivel` / `objetivo` / `equipamiento` / `valoracion` | Valor válido del enum |
| `limitaciones` / `comentario` | ≤ 500 |
| `series` | 1..10 |
| `repeticiones` | 1..60 |
| `descansoSegundos` | 0..180 |
| `orden` | 1..len(exercises) sin repetir |

Errores de validación → 422 con detalle por campo:
```json
{ "error": { "code": "validation", "message": "Datos inválidos", "fields": { "diasPorSemana": "Debe ser 2, 3, 4 o 5" } } }
```

---

## 8. Generador de planes (servicio interno)

Aunque el front no lo invoca directamente, es la pieza diferencial. Contrato sugerido:

```
Input  PlanRequest {
  profile: UserProfile
  recentFeedback: List<{ session, valoracion, comentario? }>  // última semana
}
Output PlanDraft {
  sessions: List<{ nombre, diaNumero, diaNombre, duracionEstimadaMin, exercises: List<...> }>
}
```

Implementación previsible:
- Prompt a un LLM con el `PlanRequest` serializado y un catálogo de ejercicios etiquetado por `equipamiento` / grupo muscular / dificultad.
- Validación post-LLM (estructura, rangos, no duplicar ejercicios consecutivos, respetar limitaciones).
- Si la validación falla, reintentar (máx 2). Si todo falla → 503 al endpoint público.

---

## 9. Consideraciones no funcionales

- **Auth**: JWT access + refresh rotativo. Access ~1h, refresh ~30 días con rotación.
- **Rate limit**: 60 req/min por usuario en endpoints de lectura, 10 req/min en `plans/generate`.
- **Auditoría**: log de creación de plan (timestamp, profile snapshot, feedback usado, modelo invocado, latencia).
- **Privacidad**: `limitaciones` y `comentario` pueden contener información sensible (lesiones). Almacenar cifrado en reposo.
- **Borrado**: endpoint `DELETE /v1/me` que elimina usuario, perfil, planes y feedback en cascada (RGPD).
- **Histórico**: el cliente futuro mostrará progreso. Mantener todos los `WeeklyPlan` archivados con sus feedback para esa función — el endpoint público vendrá después (`GET /v1/plans?archived=true`).
- **Versionado**: `/v1` en URL. Cambios incompatibles → `/v2`. Añadir campos opcionales no rompe.

---

## 10. Mapping front → backend

Resumen ejecutivo de cómo cada llamada del front se mapea:

| Front | Endpoint |
|---|---|
| `AuthRepository.signUp` | `POST /v1/auth/sign-up` |
| `AuthRepository.signIn` | `POST /v1/auth/sign-in` |
| `AuthRepository.signOut` | `POST /v1/auth/sign-out` |
| `AuthRepository.getCurrentUser` | `GET /v1/auth/me` |
| `ProfileRepository.saveProfile` | `PUT /v1/profile` |
| `ProfileRepository.getProfile` | `GET /v1/profile` |
| `PlanRepository.generatePlan` | `POST /v1/plans/generate` |
| `PlanRepository.getActivePlan` | `GET /v1/plans/active` |
| `PlanRepository.completeSession` | `POST /v1/sessions/{id}/complete` |
| `PlanRepository.submitFeedback` | `POST /v1/sessions/{id}/feedback` |

Este mapping permite sustituir cada `MockXxxRepository` por una implementación HTTP sin tocar nada de la capa de presentación.

---

## 11. Lo que **no** está en el alcance todavía

- Recuperación de contraseña / reset.
- Verificación de email.
- Login social (Google/Apple).
- Notificaciones push.
- Pago / suscripción.
- Múltiples planes simultáneos.
- Edición manual de sesiones por el usuario.
- Histórico visible en cliente.

Cuando se aborden, ampliar este documento sin romper el contrato actual.
