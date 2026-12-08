package com.example.app_apromixpolo

import android.app.AppOpsManager
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Process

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

    /**
     * Foreground time per launchable app between [start] and [end]
     * (milliseconds), longest first. Apps under one minute are left out.
     */
    @Suppress("DEPRECATION")
    fun usage(start: Long, end: Long): List<Map<String, Any>> {
        val totals = HashMap<String, Long>()
        val startedAt = HashMap<String, Long>()
        val openScreens = HashMap<String, MutableSet<String>>()

        fun close(pkg: String, time: Long) {
            val from = startedAt.remove(pkg) ?: return
            totals[pkg] = (totals[pkg] ?: 0L) + (time - from)
        }

        val events = manager.queryEvents(start, end)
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
                // 23 = activity stopped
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
        startedAt.keys.toList().forEach { close(it, end) }

        val packages = context.packageManager
        return totals.entries
            .filter { it.value >= 60_000 }
            .filter { it.key != context.packageName }
            .filter { packages.getLaunchIntentForPackage(it.key) != null }
            .sortedByDescending { it.value }
            .map {
                mapOf(
                    "packageName" to it.key,
                    "name" to label(packages, it.key),
                    "minutes" to (it.value / 60_000).toInt(),
                )
            }
    }

    /** Every app with a launcher icon, sorted by name. */
    fun installedApps(): List<Map<String, String>> {
        val packages = context.packageManager
        val launcher = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
        return packages.queryIntentActivities(launcher, 0)
            .map { it.activityInfo.packageName to it.loadLabel(packages).toString() }
            .filter { it.first != context.packageName }
            .distinctBy { it.first }
            .sortedBy { it.second.lowercase() }
            .map { mapOf("packageName" to it.first, "name" to it.second) }
    }

    private fun label(packages: PackageManager, pkg: String): String =
        try {
            packages.getApplicationLabel(packages.getApplicationInfo(pkg, 0)).toString()
        } catch (e: PackageManager.NameNotFoundException) {
            pkg
        }
}
