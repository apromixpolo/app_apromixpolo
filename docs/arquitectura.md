# Arquitectura

App local para Android, sin servidor ni cuentas. MVVM con repositorios, siguiendo la [guía de Flutter](https://docs.flutter.dev/app-architecture/guide).

Flujo: pantalla → ViewModel → repositorio → base de datos.

## Carpetas en `lib/`

| Carpeta | Contenido |
|---|---|
| core/ | Tema, navegación, utilidades y componentes comunes |
| data/ | Base de datos, repositorios y conexión con Android |
| domain/ | Modelos y reglas: racha, retos, hora de regalo |
| features/ | today, routines, focus, progress, usage, settings |

## Arquitectura objetivo (en migración)

Se está migrando a una estructura por módulo. Mientras un módulo no se migre, sigue como se describe arriba.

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

Orden de migración: focus, usage, progress, routines y today, apps y settings.

Ya migrados: `focus`, `usage` y `progress`. `focus` es el ejemplo a seguir:
- El reloj usa su propio estado (`focusRemainingProvider`), así que solo se redibuja el reloj cada segundo.
- Cada widget de `boundary/widgets/` lee solo la parte del estado que muestra (con `select`).
- Las rutinas entran al `service` como funciones; la conexión está únicamente en `controller/focus_providers.dart`.
- El puente con Android (`UsageService`, `InstalledApp`) está en `core/platform/` porque lo usan varios módulos.
- `progress` es de solo lectura: las sesiones de concentración entran al service como una función con un tipo propio (`ProgressFocusSession`).
- `usage` no extiende `BaseDao` (su tabla tiene clave compuesta): usa `guardDb` para reportar errores igual.
- `routines` se migra en dos ramas. Primera (`routines-today`): el registro diario (`RoutineLogService`, pantalla Hoy y detalle). Segunda (`routines-manage`): `RoutineService` (crear, editar, desactivar, apps vinculadas y apps bloqueadas), formulario y lista divididos en widgets y diálogos. `RoutineRepository` y `domain/` desaparecen; `RoutineService` recibe `syncDay` como función.
- `lib/shared/` guarda lo que usan varios módulos: `RoutineStatus`, `dateKey` y los textos comunes (`labels.dart`).

## Librerías

| Para | Librería |
|---|---|
| Base de datos | drift |
| Estado y dependencias | flutter_riverpod |
| Navegación | go_router |
| Gráficas | fl_chart |
| Notificaciones | flutter_local_notifications |
| Fechas | intl |

## Por validar
Tiempo de uso y avisos sobre otras apps: probar `usage_stats` y `flutter_overlay_window`; si no sirven, escribir esa parte en Kotlin. Detectar scroll continuo requiere un servicio en segundo plano.
