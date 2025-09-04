package de.perfect.weddingplanner

import android.annotation.SuppressLint
import android.app.Service
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.widget.RemoteViews

class CountdownUpdateService : Service() {
    private val handler = Handler(Looper.getMainLooper())
    private val runnable = object : Runnable {
        override fun run() {
            updateAllCountdownWidgets(applicationContext)
            handler.postDelayed(this, 1000)
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        handler.post(runnable)
        return START_STICKY
    }

    override fun onDestroy() {
        handler.removeCallbacks(runnable)
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null
}

fun updateAllCountdownWidgets(context: Context) {
    val appWidgetManager = AppWidgetManager.getInstance(context)

    listOf(
        CountdownWidgetSmall::class.java to R.layout.countdown_widget_small,
        CountdownWidgetMedium::class.java to R.layout.countdown_widget_medium
    ).forEach { (provider, layoutId) ->
        val ids = appWidgetManager.getAppWidgetIds(ComponentName(context, provider))
        ids.forEach { id ->
            val views = updateAppWidgetCommon(
                context, RemoteViews(context.packageName, layoutId)
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}


@SuppressLint("ImplicitSamInstance")
fun stopServiceIfNoWidgets(context: Context) {
    val appWidgetManager = AppWidgetManager.getInstance(context)

    val smallIds = appWidgetManager.getAppWidgetIds(
        ComponentName(context, CountdownWidgetSmall::class.java)
    )
    val mediumIds = appWidgetManager.getAppWidgetIds(
        ComponentName(context, CountdownWidgetMedium::class.java)
    )

    if (smallIds.isEmpty() && mediumIds.isEmpty()) {
        context.stopService(Intent(context, CountdownUpdateService::class.java))
    }
}