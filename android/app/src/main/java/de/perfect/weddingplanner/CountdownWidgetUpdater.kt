package de.perfect.weddingplanner

import android.annotation.SuppressLint
import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.Looper
import es.antonborri.home_widget.HomeWidgetPlugin
import java.util.concurrent.TimeUnit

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
                handler.postDelayed(this, 60_000L)
            }
        }

        handlerMap[widgetClass] = handler
        runnableMap[widgetClass] = runnable
        handler.post(runnable)
    }

    fun stopForegroundUpdates(widgetClass: Class<*>) {
        runnableMap[widgetClass]?.let { handlerMap[widgetClass]?.removeCallbacks(it) }
        runnableMap.remove(widgetClass)
        handlerMap.remove(widgetClass)
    }

    /** Schedule background alarm only if event is < 1 hour away */
    fun maybeScheduleBackgroundAlarm(context: Context, widgetClass: Class<*>) {
        cancelBackgroundAlarm(context, widgetClass)

        val data = HomeWidgetPlugin.getData(context)
        val date = data.getString("date", "")?.parseIsoToDate() ?: return

        val totalMillis = timeRemaining(date).toMillis()
        if (totalMillis in 1..TimeUnit.HOURS.toMillis(1)) {
            scheduleBackgroundAlarm(context, widgetClass)
        }
    }

    /** Background alarm: repeats every minute safely, layoutId passed via Intent */
    @SuppressLint("ShortAlarm")
    private fun scheduleBackgroundAlarm(context: Context, widgetClass: Class<*>) {
        val intent = Intent(context, widgetClass).apply { action = ACTION_COUNTDOWN_UPDATE }

        val pendingIntent = PendingIntent.getBroadcast(
            context,
            widgetClass.hashCode(),
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val triggerAt = System.currentTimeMillis() + 60_000L

        alarmManager.setInexactRepeating(AlarmManager.RTC_WAKEUP, triggerAt, 60_000L, pendingIntent)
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
        val layoutId = when (widgetClass) {
            CountdownWidgetSmall::class.java -> R.layout.countdown_widget_small
            CountdownWidgetMedium::class.java -> R.layout.countdown_widget_medium
            else -> return
        }

        val appWidgetManager = AppWidgetManager.getInstance(context)
        val appWidgetIds = appWidgetManager.getAppWidgetIds(ComponentName(context, widgetClass))

        var finished = true

        for (appWidgetId in appWidgetIds) {
            finished = updateAppWidget(context, appWidgetManager, appWidgetId, layoutId)
        }

        println("Finished ${widgetClass.simpleName}: $finished")

        if (finished) {
            stopForegroundUpdates(widgetClass)
            cancelBackgroundAlarm(context, widgetClass)
        }
    }
}
