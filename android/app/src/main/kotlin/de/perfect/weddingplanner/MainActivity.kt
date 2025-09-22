package de.perfect.weddingplanner

import android.content.ComponentName
import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    private val iconChannelName = "dynamic_icon_channel"
    private val appGroupChannelName = "app_group_storage"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger, iconChannelName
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

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger, appGroupChannelName
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getAppGroupPath" -> {
                    try {
                        val filesDir: File = applicationContext.filesDir
                        result.success(filesDir.absolutePath)
                    } catch (e: Exception) {
                        result.error(
                            "PATH_ERROR", "Unable to get app group path", e.localizedMessage
                        )
                    }
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun changeIcon(iconName: String?) {
        val pm = applicationContext.packageManager
        val pkg = applicationContext.packageName

        // All aliases, including green (default)
        val aliases = listOf("green", "blue", "orange", "pink", "pride")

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

        val aliases = listOf("green", "blue", "orange", "pink", "pride")
        for (alias in aliases) {
            val component = ComponentName(pkg, "$pkg.$alias")
            if (pm.getComponentEnabledSetting(component) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) {
                return alias
            }
        }
        return "green" // default fallback
    }
}
