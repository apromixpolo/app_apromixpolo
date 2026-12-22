package com.example.app_apromixpolo

import android.content.Context

/** What the scroll guard needs from the app. Flutter sends it; it is kept in preferences. */
data class ScrollGuardConfig(
    val packages: Set<String>,
    /** Minutes of scrolling before the small notice. 0 = off. */
    val smallMinutes: Int,
    /** Minutes of scrolling before the full screen pause. 0 = off. */
    val fullMinutes: Int,
    /** Shared daily limit of the blacklisted apps, in minutes. */
    val limitMinutes: Int,
    /** While the gift hour runs there are no notices. Epoch milliseconds, 0 = none. */
    val giftUntil: Long,
    val routineName: String,
    val routineMinimum: String,
    val routineReason: String,
    val streak: Int,
) {
    fun save(context: Context) {
        context.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit()
            .putStringSet("packages", packages)
            .putInt("smallMinutes", smallMinutes)
            .putInt("fullMinutes", fullMinutes)
            .putInt("limitMinutes", limitMinutes)
            .putLong("giftUntil", giftUntil)
            .putString("routineName", routineName)
            .putString("routineMinimum", routineMinimum)
            .putString("routineReason", routineReason)
            .putInt("streak", streak)
            .apply()
    }

    companion object {
        private const val FILE = "scroll_guard_config"

        fun fromArguments(args: Map<*, *>): ScrollGuardConfig = ScrollGuardConfig(
            packages = (args["packages"] as? List<*>)?.filterIsInstance<String>()?.toSet() ?: emptySet(),
            smallMinutes = (args["smallMinutes"] as? Number)?.toInt() ?: 0,
            fullMinutes = (args["fullMinutes"] as? Number)?.toInt() ?: 0,
            limitMinutes = (args["limitMinutes"] as? Number)?.toInt() ?: 0,
            giftUntil = (args["giftUntil"] as? Number)?.toLong() ?: 0L,
            routineName = args["routineName"] as? String ?: "",
            routineMinimum = args["routineMinimum"] as? String ?: "",
            routineReason = args["routineReason"] as? String ?: "",
            streak = (args["streak"] as? Number)?.toInt() ?: 0,
        )

        fun load(context: Context): ScrollGuardConfig {
            val prefs = context.getSharedPreferences(FILE, Context.MODE_PRIVATE)
            return ScrollGuardConfig(
                packages = prefs.getStringSet("packages", emptySet()) ?: emptySet(),
                smallMinutes = prefs.getInt("smallMinutes", 0),
                fullMinutes = prefs.getInt("fullMinutes", 0),
                limitMinutes = prefs.getInt("limitMinutes", 0),
                giftUntil = prefs.getLong("giftUntil", 0L),
                routineName = prefs.getString("routineName", "") ?: "",
                routineMinimum = prefs.getString("routineMinimum", "") ?: "",
                routineReason = prefs.getString("routineReason", "") ?: "",
                streak = prefs.getInt("streak", 0),
            )
        }
    }
}
