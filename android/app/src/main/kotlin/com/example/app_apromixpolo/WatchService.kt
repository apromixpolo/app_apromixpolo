package com.example.app_apromixpolo

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.graphics.Color
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.provider.Settings
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

/**
 * Soft block during a focus session: when one of the blocked apps comes to
 * the foreground, a pause screen is shown. The user can continue.
 */
class WatchService : Service() {
    companion object {
        /** True while a focus session is guarded. The scroll guard stays quiet then. */
        @Volatile
        var running = false
    }

    private val handler = Handler(Looper.getMainLooper())
    private var blocked = emptySet<String>()
    private var label = ""
    private var endsAt = 0L
    private var lastQuery = 0L
    private var current: String? = null
    private var dismissedFor: String? = null
    private var overlay: View? = null

    private val tick = object : Runnable {
        override fun run() {
            if (System.currentTimeMillis() >= endsAt) {
                stopSelf()
                return
            }
            check()
            handler.postDelayed(this, 1_000)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        blocked = intent?.getStringArrayExtra("packages")?.toSet() ?: emptySet()
        label = intent?.getStringExtra("label") ?: ""
        endsAt = intent?.getLongExtra("endsAt", 0L) ?: 0L
        if (blocked.isEmpty() || endsAt <= System.currentTimeMillis()) {
            stopSelf()
            return START_NOT_STICKY
        }
        running = true
        startInForeground()
        handler.removeCallbacks(tick)
        hideOverlay()
        current = null
        dismissedFor = null
        lastQuery = System.currentTimeMillis() - 10_000
        handler.post(tick)
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        running = false
        handler.removeCallbacks(tick)
        hideOverlay()
        super.onDestroy()
    }

    @Suppress("DEPRECATION")
    private fun startInForeground() {
        val channel = "focus_guard"
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            getSystemService(NotificationManager::class.java).createNotificationChannel(
                NotificationChannel(channel, "Sesión de concentración", NotificationManager.IMPORTANCE_LOW)
            )
            Notification.Builder(this, channel)
        } else {
            Notification.Builder(this)
        }
        val notification = builder
            .setContentTitle("Concentración en curso")
            .setContentText(if (label.isEmpty()) "Cuidando tu sesión" else "Cuidando: $label")
            .setSmallIcon(R.mipmap.ic_launcher)
            .setOngoing(true)
            .build()

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(1, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE)
        } else {
            startForeground(1, notification)
        }
    }

    @Suppress("DEPRECATION")
    private fun check() {
        val manager = getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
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

        // Leaving the app ends the user's "continue" choice.
        if (current != dismissedFor) dismissedFor = null

        val hit = current?.takeIf { it in blocked }
        if (hit == null) {
            hideOverlay()
        } else if (overlay == null && hit != dismissedFor) {
            showOverlay(hit)
        }
    }

    private fun appName(pkg: String): String =
        try {
            packageManager.getApplicationLabel(packageManager.getApplicationInfo(pkg, 0)).toString()
        } catch (e: PackageManager.NameNotFoundException) {
            pkg
        }

    private fun showOverlay(pkg: String) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O || !Settings.canDrawOverlays(this)) return

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(64, 64, 64, 64)
            setBackgroundColor(Color.parseColor("#F2020202"))
        }
        card.addView(TextView(this).apply {
            text = "Haz una pausa.\n${appName(pkg)} te aleja de " +
                if (label.isEmpty()) "tu sesión." else "«$label»."
            textSize = 22f
            gravity = Gravity.CENTER
            setTextColor(Color.WHITE)
            setPadding(0, 0, 0, 48)
        })
        card.addView(Button(this).apply {
            text = "Volver a mi rutina"
            setOnClickListener {
                hideOverlay()
                packageManager.getLaunchIntentForPackage(packageName)?.let {
                    it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    startActivity(it)
                }
            }
        })
        card.addView(Button(this).apply {
            text = "Continuar de todos modos"
            setOnClickListener {
                dismissedFor = pkg
                hideOverlay()
            }
        })

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        )
        getSystemService(WindowManager::class.java).addView(card, params)
        overlay = card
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
    }
}
