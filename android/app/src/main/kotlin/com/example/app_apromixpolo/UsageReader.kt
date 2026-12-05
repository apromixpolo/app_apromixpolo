package com.example.app_apromixpolo

import android.app.AppOpsManager
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Process
import java.util.Calendar

/** Reads app usage from Android's usage events. */
class UsageReader(private val context: Context) {
    private val manager =
        context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager

    @Suppress("DEPRECATION")
    fun hasAccess(): Boolean {
        val ops = context.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        val uid = Process.myUid()
        val name = context.packageName
        val mode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            ops.unsafeCheckOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS, uid, name)
        } else {
            ops.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS, uid, name)
        }
        return mode == AppOpsManager.MODE_ALLOWED
    }

    /** Foreground time per launchable app since midnight, longest first. */
    @Suppress("DEPRECATION")
    fun todayUsage(): List<Map<String, Any>> {
        val midnight = Calendar.getInstance().apply {
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis
        val now = System.currentTimeMillis()

        val totals = HashMap<String, Long>()
        val startedAt = HashMap<String, Long>()
        val openScreens = HashMap<String, MutableSet<String>>()

        fun close(pkg: String, time: Long) {
            val start = startedAt.remove(pkg) ?: return
            totals[pkg] = (totals[pkg] ?: 0L) + (time - start)
        }

        val events = manager.queryEvents(midnight, now)
        val event = UsageEvents.Event()
        while (events.hasNextEvent()) {
            events.getNextEvent(event)
            val pkg = event.packageName
            val screen = event.className ?: ""
            when (event.eventType) {
                UsageEvents.Event.MOVE_TO_FOREGROUND -> {
                    openScreens.getOrPut(pkg) { mutableSetOf() }.add(screen)
                    startedAt.putIfAbsent(pkg, event.timeStamp)
                }
                // 2 = paused, 23 = stopped
                UsageEvents.Event.MOVE_TO_BACKGROUND, 23 -> {
                    val screens = openScreens[pkg] ?: continue
                    screens.remove(screen)
                    if (screens.isEmpty()) close(pkg, event.timeStamp)
                }
                // 16 = screen off, 26 = shutdown
                16, 26 -> {
                    startedAt.keys.toList().forEach { close(it, event.timeStamp) }
                    openScreens.clear()
                }
            }
        }
        startedAt.keys.toList().forEach { close(it, now) }

        val packages = context.packageManager
        return totals.entries
            .filter { it.value >= 60_000 }
            .filter { packages.getLaunchIntentForPackage(it.key) != null }
            .sortedByDescending { it.value }
            .map { mapOf("name" to label(packages, it.key), "minutes" to (it.value / 60_000).toInt()) }
    }

    private fun label(packages: PackageManager, pkg: String): String =
        try {
            packages.getApplicationLabel(packages.getApplicationInfo(pkg, 0)).toString()
        } catch (e: PackageManager.NameNotFoundException) {
            pkg
        }
}
