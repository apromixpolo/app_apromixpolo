# Decisiones (diciembre 2026)

| Decisión | Motivo |
|---|---|
| Nota breve opcional por rutina y día (`routine_log.note`) | Está en el diseño aprobado |
| "Completar rutina" solo sin subtareas | Con subtareas se cumple al marcarlas |
| Flutter, Android primero | Prioridad actual |
| SQLite con Drift | Datos relacionados y consultas para gráficas |
| MVVM con repositorios | Separar pantallas y reglas, y poder probarlas |
| Código en inglés, app en español | Convención del proyecto |
| Bloqueo suave | Respeta la autonomía y es más sencillo en Android |
| Sin límites por app en la primera versión | Simplicidad |
| Concentración sin notificación ni servicio en segundo plano por ahora | La cuenta se calcula con la hora de fin y se corrige al volver a la app |
| Los descansos no se registran; solo el tiempo de enfoque | Los registros miden concentración |
| Una sesión abierta al cerrar la app se guarda como interrumpida con 0 min | No se puede saber cuánto duró |
| La racha se calcula desde `routine_log` por ahora | La tabla `day` y la recuperación con reto llegan en el paso 4 |
| Constancia mensual = últimos 30 días | Evita que el 1 de cada mes empiece en 0 |
| Tendencia = diferencia en puntos entre la primera y la última de las últimas 4 semanas | Coincide con el diseño (71% a 92% = +21%) |
| Línea de tiempo sin hora | No se guarda la hora en que se cumple una rutina |
| Anuncio "Patrocinado" fuera por ahora | Los anuncios van en el paso 7 |
