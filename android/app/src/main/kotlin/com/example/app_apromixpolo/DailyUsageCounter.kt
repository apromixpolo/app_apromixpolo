package com.example.app_apromixpolo

import android.content.Context
import java.util.Calendar

/**
 * Time spent today in the blacklisted apps, outside the gift hour. It is kept
 * in preferences and starts again each day.
 */
class DailyUsageCounter(context: Context) {
    private val prefs = context.getSharedPreferences("scroll_guard_day", Context.MODE_PRIVATE)

    private fun today(): String {
        val c = Calendar.getInstance()
        return "${c.get(Calendar.YEAR)}-${c.get(Calendar.MONTH) + 1}-${c.get(Calendar.DAY_OF_MONTH)}"
    }

    /** Clears the counter when the day changed. Returns true if it was cleared or never set. */
    fun isNewDay(): Boolean = prefs.getString("day", null) != today()

    /** Starts today with [seedMs] already used (what Android reports so far). */
    fun start(seedMs: Long) {
        prefs.edit().putString("day", today()).putLong("usedMs", seedMs).putInt("warnedFor", 0).apply()
    }

    val usedMs: Long get() = prefs.getLong("usedMs", 0L)
    val warnedFor: Int get() = prefs.getInt("warnedFor", 0)

    fun add(ms: Long) {
        prefs.edit().putLong("usedMs", usedMs + ms).apply()
    }

    fun markWarned(limitMinutes: Int) {
        prefs.edit().putInt("warnedFor", limitMinutes).apply()
    }
}
