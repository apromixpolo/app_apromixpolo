package com.example.app_apromixpolo

/**
 * The shared daily limit of the blacklisted apps. Passing it only warns, once;
 * it never blocks. See docs/reglas-de-negocio.md, "Avisos de uso".
 */
object DailyLimitRules {
    /**
     * True when [usedMs] reached [limitMinutes] and the user was not warned
     * yet for that limit. [warnedForMinutes] is the limit of the last warning
     * (0 = none today), so changing the limit in Settings can warn again.
     */
    fun shouldWarn(usedMs: Long, limitMinutes: Int, warnedForMinutes: Int): Boolean =
        limitMinutes > 0 &&
            usedMs >= limitMinutes * 60_000L &&
            warnedForMinutes != limitMinutes
}
