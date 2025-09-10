package de.perfect.weddingplanner

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Handler
import android.os.Looper
import java.util.Calendar

object CountdownWidgetUpdater {

    const val ACTION_COUNTDOWN_UPDATE = "de.perfect.weddingplanner.ACTION_COUNTDOWN_UPDATE"

    private val handlerMap = mutableMapOf<Class<*>, Handler>()
    private val runnableMap = mutableMapOf<Class<*>, Runnable>()

    /** Foreground per-second updates */
    fun startForegroundUpdates(context: Context, widgetClass: Class<*>) {
        stopForegroundUpdates(widgetClass)

        val handler = Handler(Looper.getMainLooper())
        val runnable = object : Runnable {
            override fun run() {
                updateWidgetAndStopIfFinished(context, widgetClass)
                handler.postDelayed(this, 1000)
            }
        }

        handlerMap[widgetClass] = handler
        runnableMap[widgetClass] = runnable
        handler.post(runnable)
    }

    fun stopForegroundUpdates(widgetClass: Class<*>) {
        runnableMap[widgetClass]?.let { runnable ->
            handlerMap[widgetClass]?.removeCallbacks(runnable)
            runnableMap.remove(widgetClass)
            handlerMap.remove(widgetClass)
        }
    }

    /** Background / killed app inexact repeating alarm */
    fun scheduleBackgroundAlarm(
        context: Context, widgetClass: Class<*>, intervalMillis: Long = 60000L
    ) {
        val intent = Intent(context, widgetClass).apply { action = ACTION_COUNTDOWN_UPDATE }

        val pendingIntent = PendingIntent.getBroadcast(
            context,
            widgetClass.hashCode(),
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val calendar = Calendar.getInstance().apply { timeInMillis = System.currentTimeMillis() }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            alarmManager.setInexactRepeating(
                AlarmManager.RTC, calendar.timeInMillis, intervalMillis, pendingIntent
            )
        } else {
            alarmManager.setRepeating(
                AlarmManager.RTC, calendar.timeInMillis, intervalMillis, pendingIntent
            )
        }
    }

    fun cancelBackgroundAlarm(context: Context, widgetClass: Class<*>) {
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            widgetClass.hashCode(),
            Intent(context, widgetClass),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarmManager.cancel(pendingIntent)
    }

    fun updateWidgetAndStopIfFinished(context: Context, widgetClass: Class<*>) {
        val appWidgetManager = AppWidgetManager.getInstance(context)
        val appWidgetIds = appWidgetManager.getAppWidgetIds(ComponentName(context, widgetClass))

        var allFinished = true

        for (appWidgetId in appWidgetIds) {
            val remaining = when (widgetClass) {
                CountdownWidgetSmall::class.java -> updateAppWidget(
                    context, appWidgetManager, appWidgetId, R.layout.countdown_widget_small
                )

                CountdownWidgetMedium::class.java -> updateAppWidget(
                    context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
                )

                else -> false
            }

            if (!remaining) allFinished = false
        }

        // Stop only if all widgets are finished
        if (allFinished) {
            stopForegroundUpdates(widgetClass)
            cancelBackgroundAlarm(context, widgetClass)
        }
    }
}
