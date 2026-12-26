package com.example.app_apromixpolo

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.SystemClock
import android.provider.Settings
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import java.util.Calendar
import org.json.JSONArray
import org.json.JSONObject

/**
 * Warns about continuous scrolling in the blacklisted apps: a small notice,
 * then a full screen pause. The rules are in [ScrollRules].
 *
 * It stays quiet during a focus session (the focus service already shows its
 * own pause screen) and during the gift hour.
 */
class ScrollGuardService : Service() {
    private val handler = Handler(Looper.getMainLooper())
    private lateinit var tracker: ForegroundTracker
    private var config = ScrollGuardConfig(emptySet(), 0, 0, 0, 0L, "", "", "", 0)
    private var rules: ScrollRules? = null
    private var overlay: View? = null
    private var overlayPackage: String? = null
    private var lastTick = 0L
    private var awayMs = 0L
    private lateinit var counter: DailyUsageCounter

    private val tick = object : Runnable {
        override fun run() {
            step()
            handler.postDelayed(this, 1_000)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        tracker = ForegroundTracker(this)
        counter = DailyUsageCounter(this)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val loaded = ScrollGuardConfig.load(this)
        startInForeground()
        if (loaded.packages.isEmpty() || (loaded.smallMinutes <= 0 && loaded.fullMinutes <= 0)) {
            stopSelf()
            return START_NOT_STICKY
        }
        // A new configuration with other minutes starts the count again.
        if (rules == null || loaded.smallMinutes != config.smallMinutes ||
            loaded.fullMinutes != config.fullMinutes
        ) {
            rules = ScrollRules(loaded.smallMinutes * 60_000L, loaded.fullMinutes * 60_000L)
        }
        config = loaded
        if (counter.isNewDay()) counter.start(usedTodayMinutes() * 60_000L)
        lastTick = SystemClock.elapsedRealtime()
        handler.removeCallbacks(tick)
        handler.post(tick)
        return START_STICKY
    }

    override fun onDestroy() {
        handler.removeCallbacks(tick)
        hideOverlay()
        super.onDestroy()
    }

    @Suppress("DEPRECATION")
    private fun startInForeground() {
        val channel = "scroll_guard"
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            getSystemService(NotificationManager::class.java).createNotificationChannel(
                NotificationChannel(channel, "Cuidado del tiempo de uso", NotificationManager.IMPORTANCE_MIN)
            )
            Notification.Builder(this, channel)
        } else {
            Notification.Builder(this)
        }
        val notification = builder
            .setContentTitle("apromixpolo")
            .setContentText("Cuidando tu tiempo en las apps de la lista negra")
            .setSmallIcon(R.mipmap.ic_launcher)
            .setOngoing(true)
            .build()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(2, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE)
        } else {
            startForeground(2, notification)
        }
    }

    private fun step() {
        val rules = rules ?: return
        val now = SystemClock.elapsedRealtime()
        // A long gap (the phone slept) is not scrolling time.
        val elapsed = (now - lastTick).coerceIn(0L, 3_000L)
        lastTick = now

        val pkg = tracker.poll()
        val inBlacklist = pkg != null && pkg in config.packages
        val quiet = WatchService.running || System.currentTimeMillis() < config.giftUntil

        if (overlay != null) {
            // The user left the app: the notice goes away and shows again on return.
            if (!inBlacklist || quiet) {
                hideOverlay()
                rules.cancelAwaiting()
            }
            return
        }

        if (inBlacklist && !WatchService.running && System.currentTimeMillis() >= config.giftUntil) {
            // Day change while the service runs.
            if (counter.isNewDay()) counter.start(0L)
            counter.add(elapsed)
            if (DailyLimitRules.shouldWarn(counter.usedMs, config.limitMinutes, counter.warnedFor)) {
                counter.markWarned(config.limitMinutes)
                showLimit(pkg!!)
                return
            }
        }

        if (inBlacklist && !quiet) {
            awayMs = 0L
            when (rules.addScrolled(elapsed)) {
                ScrollAction.SHOW_SMALL -> showSmall(pkg!!, rules)
                ScrollAction.SHOW_FULL -> showFull(pkg!!, rules)
                ScrollAction.NONE -> {}
            }
        } else if (!quiet) {
            awayMs += elapsed
            if (awayMs >= IDLE_RESET_MS) rules.reset()
        }
    }

    private fun minutes(rules: ScrollRules) = (rules.scrolledMs / 60_000L).toInt().coerceAtLeast(1)

    private fun appName(pkg: String): String =
        try {
            packageManager.getApplicationLabel(packageManager.getApplicationInfo(pkg, 0)).toString()
        } catch (e: PackageManager.NameNotFoundException) {
            pkg
        }

    private fun showSmall(pkg: String, rules: ScrollRules) {
        if (!canDraw()) {
            rules.cancelAwaiting()
            return
        }
        val view = ScrollOverlays.small(
            context = this,
            appName = appName(pkg),
            minutes = minutes(rules),
            routineName = config.routineName,
            remaining = rules.remainingSnoozes,
            onPause = {
                hideOverlay()
                rules.reset()
                goHome()
            },
            onMore = {
                hideOverlay()
                rules.snooze()
            },
        )
        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP
            y = (48 * resources.displayMetrics.density).toInt()
            horizontalMargin = 0.04f
        }
        addOverlay(view, params, pkg)
    }

    private fun showLimit(pkg: String) {
        if (!canDraw()) return
        val view = ScrollOverlays.limit(
            context = this,
            limitMinutes = config.limitMinutes,
            onBack = {
                hideOverlay()
                openApp("/today")
            },
            onContinue = { hideOverlay() },
        )
        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP
            y = (48 * resources.displayMetrics.density).toInt()
            horizontalMargin = 0.04f
        }
        addOverlay(view, params, pkg)
    }

    private fun showFull(pkg: String, rules: ScrollRules) {
        if (!canDraw()) {
            rules.cancelAwaiting()
            return
        }
        val view = ScrollOverlays.full(
            context = this,
            appName = appName(pkg),
            minutes = minutes(rules),
            limitText = limitText(),
            routineName = config.routineName,
            routineDetail = routineDetail(),
            streak = config.streak,
            remaining = rules.remainingSnoozes,
            onBack = { reason ->
                finish(reason, pkg)
                rules.reset()
                openApp("/today")
            },
            onFocus = { reason ->
                finish(reason, pkg)
                rules.reset()
                openApp("/focus")
            },
            onMore = { reason ->
                finish(reason, pkg)
                rules.snooze()
            },
        )
        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        )
        addOverlay(view, params, pkg)
    }

    private fun canDraw() =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.M && Settings.canDrawOverlays(this)

    private fun addOverlay(view: View, params: WindowManager.LayoutParams, pkg: String) {
        getSystemService(WindowManager::class.java).addView(view, params)
        overlay = view
        overlayPackage = pkg
    }

    private fun hideOverlay() {
        overlay?.let {
            try {
                getSystemService(WindowManager::class.java).removeView(it)
            } catch (e: IllegalArgumentException) {
                // Already removed.
            }
        }
        overlay = null
        overlayPackage = null
    }

    /** Closes the full screen pause and keeps the optional reason. */
    private fun finish(reason: String?, pkg: String) {
        hideOverlay()
        if (reason != null) saveReason(reason, pkg)
    }

    private fun limitText(): String {
        val limit = config.limitMinutes
        if (limit <= 0) return "Tú decides si quieres cerrar aquí y recuperar tu ritmo."
        val used = usedTodayMinutes()
        val left = limit - used
        return if (left > 0) {
            "Te quedan $left min de tu límite diario; tú decides si quieres cerrar aquí y recuperar tu ritmo."
        } else {
            "Ya superaste tu límite diario de $limit min; tú decides si quieres cerrar aquí y recuperar tu ritmo."
        }
    }

    /** Minutes today in the blacklisted apps. */
    private fun usedTodayMinutes(): Int {
        val reader = UsageReader(this)
        if (!reader.hasAccess()) return 0
        val start = Calendar.getInstance().apply {
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis
        return reader.usage(start, System.currentTimeMillis())
            .filter { it["packageName"] in config.packages }
            .sumOf { (it["minutes"] as? Int) ?: 0 }
    }

    private fun routineDetail(): String {
        val parts = mutableListOf<String>()
        if (config.routineMinimum.isNotEmpty()) parts.add("Versión mínima: ${config.routineMinimum}")
        if (config.routineReason.isNotEmpty()) parts.add("Motivo: ${config.routineReason}")
        return parts.joinToString(" · ")
    }

    private fun goHome() {
        startActivity(
            Intent(Intent.ACTION_MAIN)
                .addCategory(Intent.CATEGORY_HOME)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        )
    }

    private fun openApp(route: String) {
        startActivity(
            Intent(this, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                .putExtra("route", route)
        )
    }

    /** Keeps the last reasons on the phone, for a later screen. */
    private fun saveReason(reason: String, pkg: String) {
        val prefs = getSharedPreferences("scroll_guard_log", Context.MODE_PRIVATE)
        val list = try {
            JSONArray(prefs.getString("reasons", "[]"))
        } catch (e: Exception) {
            JSONArray()
        }
        list.put(
            JSONObject()
                .put("at", System.currentTimeMillis())
                .put("package", pkg)
                .put("reason", reason)
        )
        // Keep the last 200.
        val start = (list.length() - 200).coerceAtLeast(0)
        val kept = JSONArray()
        for (i in start until list.length()) kept.put(list.get(i))
        prefs.edit().putString("reasons", kept.toString()).apply()
    }

    private companion object {
        /** Time away from the blacklisted apps that ends a scrolling streak. */
        const val IDLE_RESET_MS = 2 * 60_000L
    }
}
