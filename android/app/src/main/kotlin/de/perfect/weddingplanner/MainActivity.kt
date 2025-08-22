package de.perfect.weddingplanner

import android.content.ComponentName
import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "dynamic_icon_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger, channelName
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "changeIcon" -> {
                    val iconName = call.argument<String>("iconName")
                    changeIcon(iconName)
                    result.success(null)
                }

                "getCurrentIcon" -> {
                    result.success(getCurrentIcon())
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun changeIcon(iconName: String?) {
        val pm = applicationContext.packageManager
        val pkg = applicationContext.packageName

        // All aliases, including green (default)
        val aliases = listOf("green", "blue", "orange", "pink")

        // First, disable all
        for (alias in aliases) {
            pm.setComponentEnabledSetting(
                ComponentName(pkg, "$pkg.$alias"),
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP
            )
        }

        // Then enable selected (default to green if null/empty)
        val selected = if (iconName.isNullOrEmpty()) "green" else iconName
        pm.setComponentEnabledSetting(
            ComponentName(pkg, "$pkg.$selected"),
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
            PackageManager.DONT_KILL_APP
        )
    }

    private fun getCurrentIcon(): String {
        val pm = applicationContext.packageManager
        val pkg = applicationContext.packageName

        val aliases = listOf("green", "blue", "orange", "pink")
        for (alias in aliases) {
            val component = ComponentName(pkg, "$pkg.$alias")
            if (pm.getComponentEnabledSetting(component) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) {
                return alias
            }
        }
        return "green" // default fallback
    }
}
