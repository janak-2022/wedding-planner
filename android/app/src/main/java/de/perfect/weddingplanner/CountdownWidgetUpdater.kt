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
import android.util.Log
import es.antonborri.home_widget.HomeWidgetPlugin
import java.util.concurrent.TimeUnit

object CountdownWidgetUpdater {

    private const val TAG = "CountdownWidgetUpdater"

    const val ACTION_COUNTDOWN_UPDATE = "de.perfect.weddingplanner.ACTION_COUNTDOWN_UPDATE"
    private const val PENDING_INTENT_ID = 1001

    private var handler: Handler? = null
    private var runnable: Runnable? = null

    /** Start both foreground and background updates */
    fun startUpdate(context: Context) {
        val data = HomeWidgetPlugin.getData(context)
        val remaining = data.getString("date", "")?.parseIsoToDate()?.remainingTime() ?: return

        if (remaining.finished) {
            stopUpdate(context)
            return
        }

        if (remaining.toMillis() <= TimeUnit.HOURS.toMillis(1)) {
            Log.d(TAG, "Frequent updates started (≤1h remaining)")
            startForeground(context)
            scheduleBackgroundAlarm(context)
        } else {
            stopUpdate(context)
        }
    }

    /** Stop both foreground and background updates */
    fun stopUpdate(context: Context) {
        Log.d(TAG, "Updates stopped")
        stopForeground()
        cancelBackgroundAlarm(context)
    }

    /** Foreground updates every minute */
    private fun startForeground(context: Context) {
        stopForeground()

        if (handler == null) {
            handler = Handler(Looper.getMainLooper())
        }

        runnable = object : Runnable {
            override fun run() {
                if (updateWidgetsAndStopIfFinished(context)) {
                    handler?.postDelayed(this, TimeUnit.MINUTES.toMillis(1))
                }
            }
        }

        handler?.post(runnable!!)

        Log.d(TAG, "Foreground updates started")
    }

    private fun stopForeground() {
        runnable?.let { handler?.removeCallbacks(it) }
        runnable = null
        handler = null
        Log.d(TAG, "Foreground updates stopped")
    }

    /** Background alarm every minute */
    @SuppressLint("ShortAlarm")
    private fun scheduleBackgroundAlarm(context: Context) {
        cancelBackgroundAlarm(context)

        val intent = Intent(context, CountdownWidgetReceiver::class.java).apply {
            action = ACTION_COUNTDOWN_UPDATE
        }

        val pendingIntent = PendingIntent.getBroadcast(
            context,
            PENDING_INTENT_ID,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

        alarmManager.setInexactRepeating(
            AlarmManager.RTC_WAKEUP,
            System.currentTimeMillis() + TimeUnit.MINUTES.toMillis(1),
            TimeUnit.MINUTES.toMillis(1),
            pendingIntent
        )

        Log.d(TAG, "Background alarm scheduled")
    }

    private fun cancelBackgroundAlarm(context: Context) {
        val intent = Intent(context, CountdownWidgetReceiver::class.java).apply {
            action = ACTION_COUNTDOWN_UPDATE
        }

        val pendingIntent = PendingIntent.getBroadcast(
            context,
            PENDING_INTENT_ID,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarmManager.cancel(pendingIntent)
        pendingIntent.cancel()

        Log.d(TAG, "Background alarm canceled")
    }

    fun updateWidgetsAndStopIfFinished(context: Context): Boolean {
        val widgetManager = AppWidgetManager.getInstance(context)

        val widgets = listOf(
            CountdownWidgetSmall::class.java to R.layout.countdown_widget_small,
            CountdownWidgetMedium::class.java to R.layout.countdown_widget_medium
        )

        val finished = widgets.all { (widgetClass, layoutId) ->
            widgetManager.getAppWidgetIds(ComponentName(context, widgetClass)).all {
                updateAppWidget(context, widgetManager, it, layoutId)
            }
        }

        if (finished) {
            Log.d(TAG, "Countdown finished → stopping updates")
            stopUpdate(context)
        }
        return !finished
    }
}
