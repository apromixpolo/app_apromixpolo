package com.example.app_apromixpolo

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.Color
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
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

/** Spike: shows an overlay after continuous use of a watched app. */
class WatchService : Service() {
    private val watched = setOf(
        "com.instagram.android",
        "com.zhiliaoapp.musically",
        "com.google.android.youtube",
        "com.facebook.katana",
    )
    private val limitMillis = 60_000L
    private val intervalMillis = 2_000L

    private val handler = Handler(Looper.getMainLooper())
    private var lastQuery = 0L
    private var currentApp: String? = null
    private var watchedApp: String? = null
    private var nextNoticeAt = 0L
    private var overlay: View? = null

    private val tick = object : Runnable {
        override fun run() {
            check()
            handler.postDelayed(this, intervalMillis)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        startInForeground()
        handler.removeCallbacks(tick)
        lastQuery = System.currentTimeMillis() - 10_000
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
        val channel = "watch"
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            getSystemService(NotificationManager::class.java).createNotificationChannel(
                NotificationChannel(channel, "Vigilancia de uso", NotificationManager.IMPORTANCE_LOW)
            )
            Notification.Builder(this, channel)
        } else {
            Notification.Builder(this)
        }
        val notification = builder
            .setContentTitle("apromixpolo está activo")
            .setContentText("Prueba de avisos de uso")
            .setSmallIcon(R.mipmap.ic_launcher)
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
                currentApp = event.packageName
            } else if (event.eventType == 16) { // screen off
                currentApp = null
            }
        }
        // Overlap so late events are not lost.
        lastQuery = now - intervalMillis

        val app = currentApp?.takeIf { it in watched }
        if (app != watchedApp) {
            watchedApp = app
            nextNoticeAt = SystemClock.elapsedRealtime() + limitMillis
            hideOverlay()
        }
        if (app != null && overlay == null && SystemClock.elapsedRealtime() >= nextNoticeAt) {
            showOverlay()
        }
    }

    private fun showOverlay() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O || !Settings.canDrawOverlays(this)) return

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(64, 64, 64, 64)
            setBackgroundColor(Color.parseColor("#0D2818"))
        }
        card.addView(TextView(this).apply {
            text = "Haz una pausa.\n¿Volvemos a tu rutina?"
            textSize = 20f
            gravity = Gravity.CENTER
            setTextColor(Color.WHITE)
        })
        card.addView(Button(this).apply {
            text = "Salir de la app"
            setOnClickListener {
                hideOverlay()
                startActivity(
                    Intent(Intent.ACTION_MAIN)
                        .addCategory(Intent.CATEGORY_HOME)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                )
            }
        })
        card.addView(Button(this).apply {
            text = "1 min más"
            setOnClickListener {
                nextNoticeAt = SystemClock.elapsedRealtime() + limitMillis
                hideOverlay()
            }
        })

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
            PixelFormat.TRANSLUCENT
        ).apply { gravity = Gravity.CENTER }

        getSystemService(WindowManager::class.java).addView(card, params)
        overlay = card
    }

    private fun hideOverlay() {
        overlay?.let { getSystemService(WindowManager::class.java).removeView(it) }
        overlay = null
    }
}
