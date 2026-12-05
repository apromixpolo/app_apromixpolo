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
