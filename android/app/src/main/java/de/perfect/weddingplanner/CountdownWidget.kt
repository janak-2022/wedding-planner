package de.perfect.weddingplanner

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import java.util.Calendar

class CountdownWidgetSmall : AppWidgetProvider() {
    override fun onUpdate(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_small
            )
        }

    }

    override fun onEnabled(context: Context) {
        val appWidgetManager = AppWidgetManager.getInstance(context)
        val thisWidget = ComponentName(context, CountdownWidgetSmall::class.java)
        val appWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)

        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
            )
        }
    }

    override fun onDisabled(context: Context) {

    }
}

class CountdownWidgetMedium : AppWidgetProvider() {
    override fun onUpdate(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray
    ) {
        val intent = Intent(context, CountdownWidgetMedium::class.java).apply {
            action = "de.perfect.weddingplanner.ACTION_COUNTDOWN_UPDATE"
        }
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            0,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val calendar = Calendar.getInstance().apply {
            timeInMillis = System.currentTimeMillis()
            add(Calendar.SECOND, 1)
        }

        alarmManager.setRepeating(
            AlarmManager.RTC,
            calendar.timeInMillis,
            60000,
            pendingIntent
        )

        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
            )
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == "de.perfect.weddingplanner.ACTION_COUNTDOWN_UPDATE") {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val appWidgetIds = appWidgetManager.getAppWidgetIds(
                ComponentName(context, CountdownWidgetMedium::class.java)
            )
            for (appWidgetId in appWidgetIds) {
                updateAppWidget(
                    context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
                )
            }
        }
    }

    override fun onEnabled(context: Context) {
        val appWidgetManager = AppWidgetManager.getInstance(context)
        val thisWidget = ComponentName(context, CountdownWidgetMedium::class.java)
        val appWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)

        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
            )
        }
    }

    override fun onDisabled(context: Context) {
        val intent = Intent(context, CountdownWidgetMedium::class.java)
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            0,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarmManager.cancel(pendingIntent)
    }
}