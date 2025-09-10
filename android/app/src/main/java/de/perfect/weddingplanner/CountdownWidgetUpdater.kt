package de.perfect.weddingplanner

import android.annotation.SuppressLint
import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Handler
import android.os.Looper
import es.antonborri.home_widget.HomeWidgetPlugin
import java.util.concurrent.TimeUnit

object CountdownWidgetUpdater {

    const val ACTION_COUNTDOWN_UPDATE = "de.perfect.weddingplanner.ACTION_COUNTDOWN_UPDATE"

    private val handlerMap = mutableMapOf<Class<*>, Handler>()
    private val runnableMap = mutableMapOf<Class<*>, Runnable>()
    private val layoutMap = mutableMapOf<Class<*>, Int>()

    /** Foreground per-second updates */
    fun startForegroundUpdates(context: Context, widgetClass: Class<*>, layoutId: Int) {
        stopForegroundUpdates(widgetClass)
        layoutMap[widgetClass] = layoutId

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
        runnableMap[widgetClass]?.let {
            handlerMap[widgetClass]?.removeCallbacks(it)
        }
        runnableMap.remove(widgetClass)
        handlerMap.remove(widgetClass)
        layoutMap.remove(widgetClass)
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
        val startAt = System.currentTimeMillis()

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            alarmManager.setInexactRepeating(
                AlarmManager.RTC_WAKEUP, startAt, 1000L, pendingIntent
            )
        } else {
            alarmManager.setRepeating(
                AlarmManager.RTC_WAKEUP, startAt, 1000L, pendingIntent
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

        val layoutId = layoutMap[widgetClass] ?: return
        var allFinished = true

        for (appWidgetId in appWidgetIds) {
            val finished = updateAppWidget(context, appWidgetManager, appWidgetId, layoutId)
            if (!finished) allFinished = false
        }

        if (allFinished) {
            stopForegroundUpdates(widgetClass)
            cancelBackgroundAlarm(context, widgetClass)
        }
    }
}
