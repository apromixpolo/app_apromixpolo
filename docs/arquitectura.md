# Arquitectura

App local para Android, sin servidor ni cuentas. Arquitectura por módulo (BCE + Service/Controller) con Riverpod y Drift.

Flujo: pantalla → controller → service → control (DAO) → base de datos.

## Carpetas en `lib/`

| Carpeta | Contenido |
|---|---|
| core/ | Tema, navegación, `BaseDao`, puente con Android (`platform/`) y componentes comunes |
| data/ | Base de datos (Drift) y proveedor de la conexión |
| shared/ | Tipos y textos usados por varios módulos (`RoutineStatus`, `dateKey`, `labels.dart`) |
| features/ | routines, focus, progress, usage, settings, challenges, gift_hour, onboarding, reminders, scroll_guard |

## Estructura de cada módulo

```
lib/features/<module>/
  entity/       datos de las tablas (alias de las clases de Drift o clases propias)
  control/      DAOs: único acceso a la base de datos y a Android
  service/      reglas de negocio y validaciones; solo habla con control
  controller/   estado de la pantalla y eventos; único que usa el service
  boundary/
    pages/      pantallas
    widgets/    componentes pequeños y reutilizables
    dialogs/    modales y alertas
```

Reglas:
- Pantalla → controller → service → control → base de datos. Ninguna capa salta a otra.
- `core/data/base_dao.dart` ofrece `BaseDao` (CRUD común) y `DaoException`. Solo para tablas con `id` entero.
- Un módulo no importa a otro: el service recibe funciones para lo que necesite de fuera. Los tipos comunes van en `shared/`.
- Los controllers exponen estado pequeño (con `select`) para no reconstruir pantallas completas.

Todos los módulos están migrados. Notas por módulo (`focus` es el ejemplo a seguir):
- El reloj usa su propio estado (`focusRemainingProvider`), así que solo se redibuja el reloj cada segundo.
- Cada widget de `boundary/widgets/` lee solo la parte del estado que muestra (con `select`).
- Las rutinas entran al `service` como funciones; la conexión está únicamente en `controller/focus_providers.dart`.
- El puente con Android (`UsageService`, `InstalledApp`) está en `core/platform/` porque lo usan varios módulos.
- `progress` es de solo lectura: las sesiones de concentración entran al service como una función con un tipo propio (`ProgressFocusSession`).
- `usage` no extiende `BaseDao` (su tabla tiene clave compuesta): usa `guardDb` para reportar errores igual.
- `routines` se migra en dos ramas. Primera (`routines-today`): el registro diario (`RoutineLogService`, pantalla Hoy y detalle). Segunda (`routines-manage`): `RoutineService` (crear, editar, desactivar, apps vinculadas y apps bloqueadas), formulario y lista divididos en widgets y diálogos. `RoutineService` recibe `syncDay` como función.
- `settings` guarda las preferencias en la tabla `setting` (tema, límite diario, avisos de scroll, recordatorios, motivo personal) y administra la lista negra, los permisos y el borrado de datos. Un valor de 0 en los minutos de un aviso significa apagado.
- `challenges` tiene el reto de recuperación (`RecoveryService`), el de quitar una app de la lista negra (`RemovalService`) y la "liquidación" de días terminados (`SettlementService`), que crea los retos y marca los días `done`, `pending_challenge`, `recovered` o `lost`.
- `gift_hour` guarda la hora de regalo en `day.reward_hour_started_at`; las rutinas completadas entran por `controller/gift_hour_providers.dart`.
- `onboarding` es la Bienvenida; termina cuando `setting.personal_reason` deja de ser NULL.
- `reminders` programa los recordatorios de rutinas (próximos 14 días) con `NotificationGateway`, una interfaz en `core/platform/` para poder probarlo sin Android.
- `scroll_guard` envía la configuración a Android (`ScrollGuardService.kt`). Las reglas de tiempo (`ScrollRules.kt`, `DailyLimitRules.kt`) están en Kotlin con pruebas JUnit, porque funcionan con la app cerrada.
- Los módulos se conectan solo en archivos `controller/*_providers.dart` (por ejemplo `today_overview_providers.dart`, `scroll_guard_providers.dart`); los services no importan a otros módulos.
- `apps` no es un módulo: la tabla `app` la usan `usage` (lista negra) y `routines` (apps vinculadas), cada uno con su DAO. Si aparece una pantalla propia de apps, se crea entonces.
- `lib/shared/` guarda lo que usan varios módulos: `RoutineStatus`, `dateKey` y los textos comunes (`labels.dart`).

## Librerías

| Para | Librería |
|---|---|
| Base de datos | drift |
| Estado y dependencias | flutter_riverpod |
| Navegación | go_router |
| Notificaciones | flutter_local_notifications y timezone |
| Fuentes | incluidas en `assets/fonts/` |

## Android nativo (Kotlin)
| Archivo | Función |
|---|---|
| `UsageReader`, `AppIconReader` | Uso por app, apps instaladas e iconos |
| `WatchService` | Pausa durante una sesión de concentración |
| `ScrollGuardService` + `ScrollRules` + `DailyLimitRules` | Avisos de scroll y límite diario |
| `ScrollOverlays` | Vistas de los avisos (sin Flutter, porque la app puede estar cerrada) |
| `MainActivity` | Canal `apromixpolo/usage` |

Se usó `UsageStatsManager` y código propio en lugar de `flutter_overlay_window`.
