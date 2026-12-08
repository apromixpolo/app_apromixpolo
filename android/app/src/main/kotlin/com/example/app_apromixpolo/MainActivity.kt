package com.example.app_apromixpolo

import android.content.Intent
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val usage = UsageReader(this)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "apromixpolo/usage")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "hasUsageAccess" -> result.success(usage.hasAccess())
                    "installedApps" -> result.success(usage.installedApps())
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
}
