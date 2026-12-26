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
| Uso: se copian los últimos 7 días de Android a `daily_usage` cada vez que se abre la pantalla | Android solo guarda unos días de detalle; así queda historial |
| Una app es "distrae" si está en la lista negra o lo es en alguna rutina; "ayuda" si ayuda en alguna rutina; si no, "otra" | Resumen diario sin contexto de rutina |
| Desde Uso se puede agregar una app a la lista negra; quitarla espera al reto de 15 min | Agregar es libre según las reglas |
| Iconos de las apps: por ahora la inicial del nombre | Leer los iconos requiere más código de Android |
| En una rutina solo se guardan las apps que ayudan, las que distraen fuera de la lista negra y las excepciones | Las de la lista negra distraen en todas las rutinas sin repetirse; así agregar una app se aplica también a las rutinas existentes |
| La lista de apps sale de las que tienen icono de lanzador en el teléfono | Permite elegir apps que aún no has usado |
| El bloqueo suave pausa las apps solo durante la sesión de concentración, con una pantalla que permite continuar | Regla aprobada; funciona con un servicio en primer plano |
| En una sesión libre se pausa la lista negra completa | Elegir las apps al empezar queda pendiente |
| Al pausar o salir de la sesión se quita el bloqueo | Pausar es un descanso |
| Una rutina "en curso" fuera de la sesión de concentración no bloquea apps | Fuera de lo aprobado en las reglas |
| Nueva arquitectura por módulo: entity, control, service, controller y boundary (pages, widgets, dialogs). Reemplaza a "MVVM con repositorios" cuando termine la migración | Más control y archivos pequeños con una sola responsabilidad; el lag del tema era solo del modo debug |
| La migración se hace por módulos, una rama por módulo desde `develop`, empezando por `focus`, sin cambiar el comportamiento | Cambios pequeños y revisables |
| Entity: alias de la clase que genera Drift si coincide con la tabla; clase propia solo para datos combinados | Evita duplicar campos |
| `BaseDao` (en `core/data`) solo para tablas con `id` entero; las de clave compuesta llevan métodos propios | Una base común no encaja con claves compuestas |
| Carpeta `controller/` en singular | Igual que el proyecto de ejemplo |
| Los módulos no se importan entre sí: se comunican con funciones que recibe el service; los tipos comunes van en `shared/` | Evita dependencias cruzadas |
| `BaseDao.runDb` es público | Los DAOs de cada módulo lo usan para sus consultas y reportan los errores igual |
| El módulo `focus` se migró sin cambiar su comportamiento; el reloj tiene su propio estado | Antes toda la pantalla se redibujaba cada segundo |
| El puente con Android (`UsageService`, `InstalledApp`) vive en `core/platform/` | Lo usan usage, focus y routines; así ningún módulo importa a otro |
| `blockedPackages` pasa a `domain/blocking_rules.dart` hasta migrar routines | No es una regla de uso, sino de bloqueo |
| El servicio del módulo usage se llama `UsageStatsService` | `UsageService` ya es el puente con Android |
| El estado de la vista de Uso (día, semana, filtro) está en un controller con `select` | Antes cualquier cambio redibujaba toda la pantalla |
| Progress solo lee: no tiene `BaseDao` ni escribe en las tablas de otros módulos | Sus datos vienen de rutinas y concentración |
| Progress recibe las sesiones de concentración como función con un tipo propio (`ProgressFocusSession`) | No importa clases del módulo focus |
| `RoutineStatus`, `dateKey` y los textos comunes pasan a `lib/shared/` | Los usan varios módulos; así ninguno importa a routines |
| Routines se migra en dos ramas: registro diario (`routines-today`) y CRUD (`routines-manage`) | Cambios pequeños y fáciles de revisar |
| `getDay` usa una consulta con join en lugar de 3 consultas por registro | Misma lógica, menos consultas |
| `RoutineRepository` recibe `syncDay` como función mientras dura la migración | Evita que el repositorio dependa del servicio; se elimina en `routines-manage` |
| `blockedPackages` pasa a `features/routines/service/blocking_rules.dart` y se elimina `domain/` | Routines ya está migrado |
| `RoutineRepository` se reemplaza por `RoutineService` con `RoutineDao`, `SubtaskDao` y `RoutineAppDao` | Misma lógica de guardado, ahora por capas |
| Settings se migra con `SettingDao` (BaseDao, fila id 1) y `SettingsService`; `isDarkThemeProvider` pasa a `features/settings/controller/` | Es el único dato de ajustes que se usa hoy |
| No se crea un módulo `apps` | No tiene pantallas ni reglas propias; `usage` y `routines` acceden a la tabla `app` con sus DAOs |
| Se elimina `data/providers/theme_provider.dart` y `data/services/` vacío | Quedaron sin uso tras la migración |
| El sistema de diseño (negro + verde bosque) manda sobre la paleta "Azul Noche" del mapa de navegación | Las 11 vistas del PDF usan el verde |
| Las fuentes Afacad Flux, Instrument Sans y Source Code Pro se incluyen en `assets/fonts/` | Licencia SIL OFL; son variables, cada peso usa el mismo archivo |
| Las pantallas se rehacen una por rama (`feature/ui-*`); lo que necesita reglas nuevas se aprueba antes | Plan en `docs/plan-pantallas.md` |
| Se aprueban las reglas nuevas del diseño: racha, hora de regalo, retos por prioridad, avisos de scroll, límite diario compartido y quitar apps de la lista negra con reto | El PDF las muestra; ya estaban descritas en `reglas-de-negocio.md` |
| Los anuncios "Patrocinado" se quitan de las pantallas por ahora | Decisión del dueño; se retomará más adelante |
| En Hoy, la meta de concentración es 60 min al día (constante, sin ajuste todavía) | El diseño muestra "de 60 min" y no hay regla que la cambie |
| La tarjeta de redes sociales de Hoy usa el límite diario de Ajustes (45 min por defecto) y el tiempo de las apps de la lista negra | Datos que ya existen |
| Hoy muestra los últimos 40 días de racha (8 x 5) | Coincide con la cuadrícula del diseño |
| La cuadrícula de racha de Hoy muestra 5 semanas de lunes a domingo, con las iniciales L M X J V S D arriba; la semana más antigua va en la primera fila | Pedido del dueño; reemplaza la cuadrícula de 8 x 5 |
| La cuadrícula de racha de Hoy es el calendario del mes actual: la primera fila es la semana donde empieza el mes (4 a 6 filas) | Pedido del dueño, para que no se confunda; reemplaza las 5 semanas fijas |
| En la cuadrícula de racha todos los días del mes se dibujan hasta el último; los del mes son verde claro y los de otros meses un verde más fuerte | Pedido del dueño, siguiendo el calendario de Duolingo sin números |
| En Crear rutina, "Ver todas" abre el selector de apps que ayudan; no se muestran sugerencias de apps sin elegir | El diseño las muestra, pero no hay una lista de sugerencias definida |
| El botón principal del tema ya no ocupa todo el ancho por defecto; las barras inferiores lo ensanchan | Dentro de una fila, el ancho infinito aplastaba el texto de al lado (título del selector de apps) |
| El selector de apps se rediseña (hoja con asa, filas con inicial y check redondo, botón "Añadir (n)") | No había diseño en el PDF; sigue el estilo de la app |
| Los iconos de las apps se leen en Android (`AppIconReader`, PNG de 96 px, en otro hilo) y se guardan en memoria con `appIconProvider`; si no se pueden leer se muestra la inicial | Que el usuario reconozca las apps al elegirlas; los iconos no salen del teléfono |
| Los chips de apps vinculadas muestran el icono y el texto "· Ayuda" / "· Distrae" / "· Permitida" | El color nunca va solo: hay texto, y el icono identifica la app |
| En el detalle de rutina, "Completar rutina" sigue apareciendo solo si no tiene subtareas (regla de rutinas); "Enfoque" aparece siempre mientras no esté cumplida | El diseño muestra ambos botones, pero la regla es que con subtareas se cumple al marcarlas todas |
| "Enfoque" abre Concentración con la rutina elegida (`/focus?routine=id`) | Conecta el detalle con la sesión sin que routines importe a focus |
| El detalle muestra las apps que ayudan y las que distraen (lista negra menos excepciones) como chips con su icono | Igual que el diseño |
| En Concentración no se muestran aún las apps opcionales ("+ Reddit", "+ WhatsApp") ni la emoción y el número de pomodoro en los registros | El diseño las muestra, pero requieren elegir apps en sesión libre y guardar emoción; quedan para una rama aparte |
| Los modos de Concentración usan `PillTabs` (con `enabled`) en lugar de `SegmentedButton` | Igual que el diseño; siguen bloqueados mientras hay una sesión activa |
| En Progreso, "Esta semana" muestra un círculo por día (completa, mínima, no cumplida, sin datos); la leyenda incluye "Reto" pero aún no se pinta ningún día como reto | Los retos de recuperación llegan con `feature/streak-challenges`; el diseño ya los muestra en la leyenda |
| Se quitó el anuncio "Patrocinado" de Progreso | Decisión del dueño: se habla de anuncios más adelante |
| En Uso se quitó el anuncio "Patrocinado" y el filtro y el cambio Día/Semana usan `PillTabs` | Igual que el diseño; los anuncios se tratarán más adelante |
| Los avisos de scroll se apagan guardando 0 en `small_notice_minutes` / `fullscreen_notice_minutes` (encendidos = 15 / 30) | Evita cambiar la base de datos y regenerar código; el módulo de avisos leerá 0 como apagado |
| "Recordatorios de rutinas" aparece en Ajustes desactivado ("Próximamente") | Todavía no hay notificaciones; se activará con su propia rama |
| "Quitar" una app de la lista negra solo explica que requiere el reto de 15 min (próximamente) | Regla aprobada: quitar exige reto; el reto llega con `feature/streak-challenges` |
| "Borrar mis datos" borra rutinas, registros, uso y apps, pero conserva ajustes y el catálogo de retos | Dice "rutinas, rachas y registros locales"; la app necesita los ajustes y los retos para funcionar |
| Se quitó el anuncio "Patrocinado" de Ajustes | Decisión del dueño: se habla de anuncios más adelante |
| La Bienvenida tiene 3 pasos: la idea (diseño), tu motivo y el permiso de uso | El diseño solo muestra el paso 1 ("Paso 1 de 3"); los pasos 2 y 3 siguen el mismo estilo y la ruta "Contarte mi motivo" |
| La Bienvenida se considera terminada cuando `setting.personal_reason` deja de ser NULL; "Configurar después" guarda texto vacío | Evita cambiar la base de datos; el motivo vacío significa que no quiso escribirlo |
| Quien ya usaba la app verá la Bienvenida una vez | Su `personal_reason` está en NULL |
| La pantalla Reto de recuperación (`/recovery`) lee el reto pendiente de tipo `recover_streak` y, al completarlo con una reflexión, marca el día como `recovered`; si pasó el plazo, el reto vence y el día queda `lost` | Sigue las reglas aprobadas (plazo, un reto por día); la reflexión se guarda en `challenge_assignment.reflection` |
| Esta rama no crea retos ni cambia la racha: la creación del reto de ayer, el aviso en Hoy y contar los días recuperados en la racha van en `feature/streak-challenges` | Cambios pequeños y revisables; así la pantalla ya se puede probar con datos |
| Al abrir la app se "liquidan" los días terminados: todo cumplido → `done`; con rutinas no cumplidas y plazo abierto → `pending_challenge` con un reto de nivel igual a la prioridad más alta; con el plazo vencido → `lost` | Aplica las reglas aprobadas (un solo reto por día, plazo hasta las 23:59 del día siguiente) |
| Mientras el reto está abierto, la racha no se rompe ni suma; al completarlo el día cuenta (`recovered`); si vence, el día se pierde y la racha se reinicia | "Completar el reto recupera la racha" |
| Hoy muestra la tarjeta "N rutinas pendientes de ayer" con el botón "Reto" | Igual que el diseño |
| Los días recuperados se muestran con el color terciario (cuadrícula de Hoy) y el icono de reto (Progreso) | La leyenda del diseño ya incluía "Reto" |
| La reflexión del reto se guarda en `challenge_assignment.reflection`; aún no se muestra en la línea de tiempo de Progreso | Se hará en una rama aparte para mantener el cambio pequeño |
| Los días ya cerrados antes de esta versión con rutinas no cumplidas pasan a `lost` | Su plazo ya venció; el único que puede tener reto es el de ayer |
| La hora de regalo se guarda en `day.reward_hour_started_at`; el día de hoy se crea con estado `in_progress` al activarla y se "liquida" al día siguiente conservando la hora | Evita nuevas tablas; la liquidación trata `in_progress` como día sin cerrar |
| La hora de regalo no se muestra en días sin rutinas; estados: bloqueada, lista, activa (cuenta regresiva) y terminada ("Tu hora de regalo terminó") | Regla aprobada: sin rutinas no hay regalo |
| Activar la hora pide confirmación | Corre seguida y no se puede detener ni repetir ese día |
| `giftHourActiveProvider` indica si la hora corre; los avisos de scroll y el límite diario deberán respetarla. El uso dentro de la hora todavía no se descuenta del total de "Redes sociales" en Hoy | El uso se guarda por día, no por hora; se resolverá con `feature/limit-enforcement` |
| Quitar una app de la lista negra abre la pantalla `/blacklist-removal/:appId`: reto de 15 min (nivel 3) con reflexión obligatoria; solo al completarlo se quita la app | Regla aprobada. Se puede cancelar sin consecuencias (`cancelled`) y no toca la racha |
| El reto de quitar una app no tiene temporizador: igual que el de recuperación, exige escribir la reflexión | El diseño no muestra un cronómetro para los retos |
| Los recordatorios de rutinas se guardan en `setting.reminders_enabled` (columna nueva, base de datos versión 3, apagado por defecto) | Respuesta del dueño: columna nueva; hay que regenerar `app_database.g.dart` con `dart run build_runner build --delete-conflicting-outputs` |
| Las notificaciones usan `flutter_local_notifications` ^19.5.0 y `timezone` | Respuesta del dueño; se fija la versión 19 por su API conocida y porque funciona con la configuración actual de Android |
| Se programan los próximos 14 días de recordatorios y se vuelve a planear al abrir la app, al volver a primer plano y cuando cambian rutinas o su estado | Evita repeticiones semanales y no necesita saber la zona horaria; si no abres la app en 14 días, los recordatorios se acaban |
| Los recordatorios son inexactos (`inexactAllowWhileIdle`) y de importancia normal | No requieren el permiso de alarmas exactas; la señal es serena y puede tardar unos minutos |
| Una rutina ya cumplida hoy no vuelve a recordarse hoy; el texto ofrece la versión mínima si existe | "Sin presión" |
| Si el usuario niega el permiso de notificaciones, el interruptor queda apagado y se explica qué hacer | Si luego lo revoca en Android, el interruptor sigue encendido pero no llegan avisos |
| Los avisos de scroll los da un servicio nativo propio (`ScrollGuardService`) que cuenta el tiempo seguido en las apps de la lista negra; las reglas de tiempo están en `ScrollRules.kt` con pruebas JUnit | Las reglas aprobadas: aviso pequeño a los 15 min, pausa a pantalla completa a los 30, "5 min más" 2 veces y luego la pantalla completa |
| "Seguidos" = sin salir de las apps de la lista negra más de 2 minutos; los "5 min más" y la cuenta se reinician al salir | Android no dice cuándo se "deja" el scroll; 2 min evita reiniciar por un cambio breve de app |
| Los avisos no salen durante una sesión de concentración (ya tiene su pantalla de pausa) ni durante la hora de regalo | Reglas de concentración y de hora de regalo |
| Las dos pantallas siguen el diseño con vistas nativas (colores del tema oscuro); no usan las fuentes de la app | No hay motor de Flutter con la app cerrada |
| Pausa a pantalla completa: "Volver a mi rutina" abre Hoy; "Ir a concentración" abre Concentración (el diseño dice "Iniciar 10 min de concentración", pero iniciar solo requiere elegir la rutina) | Se evita iniciar una sesión sin que el usuario la configure |
| El motivo opcional (Cansancio, Aburrimiento, Inercia) se guarda en el teléfono (preferencias, últimos 200); aún no se muestra | Se mostrará en una rama aparte |
| La rutina que menciona la pausa es la próxima pendiente de hoy; el texto del límite diario usa el uso de hoy en la lista negra | Igual que el diseño. Superar el límite diario aún no avisa: va en `feature/limit-enforcement` |
| Esta versión cambia el `AndroidManifest` y el Kotlin: hay que reinstalar la app (no basta recargar) | Servicio nuevo en primer plano |
| Al llegar al límite diario compartido sale un aviso (una vez por día y por límite) con "Seguir" y "Volver a mi rutina"; no bloquea | Regla aprobada: "Al superarlo avisa, no bloquea" |
| El servicio nativo lleva su propio contador del día (empieza con lo que reporta Android al arrancar) y no suma el tiempo de la hora de regalo mientras corre | La hora de regalo no cuenta para el límite; el uso por hora no existe en Android |
| El contador de "Redes sociales" en Hoy y en Uso sigue mostrando el tiempo total, incluida la hora de regalo ya usada | Android solo da el uso por día; restar la hora exigiría guardar el uso por tramos |
| Si cambias el límite en Ajustes y ya lo habías superado, puede avisar otra vez | Es un límite nuevo |
| **Periodos en las rutinas** (decisión del dueño, 26/12): cada rutina puede tener hora de fin (`routine.end_time`, base de datos versión 4, mismo día). Durante el periodo se pausan las apps de la lista negra y las marcadas "distrae" en esa rutina; al terminar el periodo o al completar la rutina se liberan las de la rutina | Pedido del dueño. Se hace en 4 ramas: `routine-period` (datos y formulario), `period-block` (pausa), `blacklist-block` y `lock-screen` (pantalla de bloqueo del PDF) |
| La pausa en el periodo no tiene "continuar" (pausa sin salida); hay una salida de emergencia con máximo 3 usos al día en cualquier app | Respuestas del dueño |
| **El límite diario bloquea** (26/12, reemplaza "avisa, no bloquea"): al llegar al límite (30/45/60/90 min) la lista negra se pausa hasta el día siguiente, con la salida de emergencia (máx. 3 usos al día en cualquier app). Los avisos de scroll a los 15 y 30 min siguen fuera de los periodos | Respuesta del dueño: "el límite se respeta siempre" |
| **Hora de regalo (reemplaza la regla anterior)**: se gana al terminar todas las rutinas del día; los minutos regalados dependen del uso de hoy en la lista negra: menos de 25 → 60; de 25 a 59 → 60 − uso; de 60 a 89 → 15; 90 → 10. Ese tiempo libre no cuenta para el límite y es la única excepción a él | Respuestas del dueño. Los huecos (25 exacto y 46 a 59) los rellené con "60 − uso"; pendiente de confirmar |
