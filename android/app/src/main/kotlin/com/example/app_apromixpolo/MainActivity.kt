package com.example.app_apromixpolo

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    /** Route asked by a notice of the scroll guard; the app takes it once. */
    private var launchRoute: String? = null

    override fun onCreate(savedInstanceState: android.os.Bundle?) {
        super.onCreate(savedInstanceState)
        launchRoute = intent?.getStringExtra("route")
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        intent.getStringExtra("route")?.let { launchRoute = it }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val usage = UsageReader(this)
        val icons = AppIconReader(this)
        // Icons are read off the main thread so long lists do not freeze it.
        val iconThread = Executors.newSingleThreadExecutor()

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "apromixpolo/usage")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "hasUsageAccess" -> result.success(usage.hasAccess())
                    "installedApps" -> result.success(usage.installedApps())
                    "appIcon" -> {
                        val pkg = call.argument<String>("packageName")
                        val size = call.argument<Number>("size")?.toInt() ?: 96
                        if (pkg == null) {
                            result.error("bad_args", "packageName is required", null)
                        } else {
                            iconThread.execute {
                                val bytes = icons.icon(pkg, size)
                                runOnUiThread { result.success(bytes) }
                            }
                        }
                    }
                    "hasOverlayPermission" -> result.success(Settings.canDrawOverlays(this))
                    "openOverlaySettings" -> {
                        startActivity(
                            Intent(
                                Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                                Uri.parse("package:$packageName")
                            )
                        )
                        result.success(null)
                    }
                    "startBlocking" -> {
                        requestNotificationPermission()
                        val intent = Intent(this, WatchService::class.java)
                            .putExtra("packages", call.argument<List<String>>("packages")?.toTypedArray())
                            .putExtra("label", call.argument<String>("label"))
                            .putExtra("endsAt", call.argument<Number>("endsAt")?.toLong() ?: 0L)
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            startForegroundService(intent)
                        } else {
                            startService(intent)
                        }
                        result.success(null)
                    }
                    "stopBlocking" -> {
                        stopService(Intent(this, WatchService::class.java))
                        result.success(null)
                    }
                    "configureScrollGuard" -> {
                        val args = call.arguments as? Map<*, *>
                        if (args == null) {
                            result.error("bad_args", "A configuration is required", null)
                        } else {
                            ScrollGuardConfig.fromArguments(args).save(this)
                            val intent = Intent(this, ScrollGuardService::class.java)
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                startForegroundService(intent)
                            } else {
                                startService(intent)
                            }
                            result.success(null)
                        }
                    }
                    "stopScrollGuard" -> {
                        stopService(Intent(this, ScrollGuardService::class.java))
                        result.success(null)
                    }
                    "takeLaunchRoute" -> {
                        result.success(launchRoute)
                        launchRoute = null
                    }
                    "openUsageSettings" -> {
                        startActivity(Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS))
                        result.success(null)
                    }
                    "usage" -> {
                        val start = call.argument<Number>("start")?.toLong()
                        val end = call.argument<Number>("end")?.toLong()
                        if (start == null || end == null) {
                            result.error("bad_args", "start and end are required", null)
                        } else if (!usage.hasAccess()) {
                            result.error("no_access", "Usage access not granted", null)
                        } else {
                            result.success(usage.usage(start, end))
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun requestNotificationPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 1)
        }
    }
}
