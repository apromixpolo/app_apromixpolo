package com.example.app_apromixpolo

import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context

/** Which app is in the foreground, read from Android's usage events. */
class ForegroundTracker(context: Context) {
    private val manager =
        context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
    private var lastQuery = System.currentTimeMillis() - 10_000
    private var current: String? = null

    /** The package in the foreground, or null when the screen is off. */
    @Suppress("DEPRECATION")
    fun poll(): String? {
        val now = System.currentTimeMillis()
        val events = manager.queryEvents(lastQuery, now)
        val event = UsageEvents.Event()
        while (events.hasNextEvent()) {
            events.getNextEvent(event)
            if (event.eventType == UsageEvents.Event.MOVE_TO_FOREGROUND) {
                current = event.packageName
            } else if (event.eventType == 16) { // screen off
                current = null
            }
        }
        // Overlap so late events are not lost.
        lastQuery = now - 2_000
        return current
    }
}
