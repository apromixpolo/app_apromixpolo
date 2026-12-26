# Plan de implementación de las pantallas

Fuente: `stitch_apromixpolo_ux_ui_design.pdf` (11 vistas, mapa de navegación y sistema de diseño).

## Fuente de verdad
- Colores, tipografía, formas y movimiento: **sistema de diseño** (negro `#020202` + verde bosque + hoja de palma). El apartado "Paleta propuesta (Azul Noche)" del mapa de navegación está desactualizado: las vistas usan el verde.
- Tipografías: Afacad Flux (títulos), Instrument Sans (cuerpo), Source Code Pro (números). Licencia SIL OFL, incluidas en `assets/fonts/`.

## Ramas (una por pantalla, desde `develop`)
| Rama | Vistas | Notas |
|---|---|---|
| `feature/design-system` | Tema, fuentes, componentes (`PillTabs`, `Tag`, `PageTitle`), encabezado y barra inferior | Base de todo lo demás |
| `feature/ui-today` | 08 Hoy | Racha, hora de regalo y reto pendiente necesitan reglas nuevas (ver abajo) |
| `feature/ui-routine-form` | 06 Crear rutina | Solo cambia lo visual |
| `feature/ui-routine-detail` | 07 Detalle de rutina | Botón "Enfoque" |
| `feature/ui-focus` | 05 Concentración | Modos Enfoque 25 / Descanso 5 / Bloque 45, ciclos, registros de hoy |
| `feature/ui-progress` | 09 Progreso | Rendimiento y línea de tiempo, racha, últimas 4 semanas |
| `feature/ui-usage` | 11 Uso | Total, ayudan / distraen / otras |
| `feature/ui-settings` | 01 Ajustes | Interruptores y límites guardados en `setting` |
| `feature/ui-onboarding` | 04 Bienvenida | Nueva pantalla y primer arranque |
| `feature/ui-recovery` | 10 Reto de recuperación | Nueva regla: retos por prioridad |
| `feature/ui-scroll-warnings` | 02 y 03 Avisos de scroll | Requiere código nativo de Android (superposición) |

## Reglas nuevas — APROBADAS el 18/12/2026
Ya están en `docs/reglas-de-negocio.md`, salvo las marcadas como nuevas, que quedan registradas en `docs/decisiones.md`:
1. Racha de constancia y mejor racha (Hoy y Progreso).
2. Hora de regalo (Hoy).
3. Reto de recuperación: nivel por prioridad (5 / 10 / 15 min), plazo hasta 23:59 y reflexión.
4. Avisos de scroll a los 15 y 30 min, "5 min más" máximo 2 veces.
5. Límite diario compartido de la lista negra (30 / 45 / 60 / 90 min).
6. Quitar apps de la lista negra solo con un reto de 15 min.
7. Anuncios discretos ("Patrocinado"): **quitados por ahora**; se hablará de ellos más adelante.

## Ramas posteriores al diseño
| Rama | Qué hizo |
|---|---|
| `feature/streak-challenges` | Cierre de días, reto pendiente de ayer, racha con días recuperados |
| `feature/gift-hour` | Hora de regalo en Hoy |
| `feature/blacklist-removal` | Quitar apps de la lista negra con reto de 15 min |
| `feature/routine-reminders` | Notificaciones de rutinas |
| `feature/limit-enforcement` | Aviso al llegar al límite diario |

## Estado: todas las pantallas del PDF están implementadas
Pendientes menores (ver `docs/decisiones.md`): reflexión del reto en la línea de tiempo, apps opcionales y emoción en Concentración, restar la hora de regalo del total de "Redes sociales", y los anuncios.
