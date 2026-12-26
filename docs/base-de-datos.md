# Base de datos

SQLite con Drift. El esquema completo está en [database.sql](database.sql).

| Tabla | Guarda |
|---|---|
| routine | Rutinas |
| subtask | Pasos de cada rutina |
| routine_log | Resultado de una rutina en un día y emoción |
| routine_log_subtask | Subtareas completadas ese día |
| challenge | Catálogo de retos |
| challenge_assignment | Retos de racha o para quitar una app de la lista negra |
| app | Apps y lista negra |
| routine_app | Si una app ayuda, distrae o es excepción en una rutina |
| focus_session | Sesiones de concentración |
| focus_session_app | Apps limitadas en cada sesión |
| day | Estado de cada día y hora de regalo |
| daily_usage | Minutos por app y día |
| setting | Ajustes (una sola fila): tema, límite diario, avisos de scroll (0 = apagado), `reminders_enabled`, `personal_reason` (NULL = falta la Bienvenida) |

La racha, el kanban, la línea de tiempo y las gráficas se calculan; no se guardan.

Las llaves foráneas deben activarse en cada conexión (`PRAGMA foreign_keys = ON`).
