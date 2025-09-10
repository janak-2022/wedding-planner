package de.perfect.weddingplanner

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent

class CountdownWidgetSmall : AppWidgetProvider() {
    override fun onUpdate(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray
    ) {
        CountdownWidgetUpdater.startForegroundUpdates(context, CountdownWidgetSmall::class.java)
        CountdownWidgetUpdater.scheduleBackgroundAlarm(context, CountdownWidgetSmall::class.java)

        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId, R.layout.countdown_widget_small)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == CountdownWidgetUpdater.ACTION_COUNTDOWN_UPDATE) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val appWidgetIds = appWidgetManager.getAppWidgetIds(
                ComponentName(
                    context, CountdownWidgetSmall::class.java
                )
            )
            for (appWidgetId in appWidgetIds) {
                updateAppWidget(
                    context, appWidgetManager, appWidgetId, R.layout.countdown_widget_small
                )
            }
        }
    }

    override fun onDisabled(context: Context) {
        CountdownWidgetUpdater.stopForegroundUpdates(CountdownWidgetSmall::class.java)
        CountdownWidgetUpdater.cancelBackgroundAlarm(context, CountdownWidgetSmall::class.java)
    }
}

class CountdownWidgetMedium : AppWidgetProvider() {
    override fun onUpdate(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray
    ) {
        CountdownWidgetUpdater.startForegroundUpdates(context, CountdownWidgetMedium::class.java)
        CountdownWidgetUpdater.scheduleBackgroundAlarm(context, CountdownWidgetMedium::class.java)

        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
            )
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == CountdownWidgetUpdater.ACTION_COUNTDOWN_UPDATE) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val appWidgetIds = appWidgetManager.getAppWidgetIds(
                ComponentName(
                    context, CountdownWidgetMedium::class.java
                )
            )
            for (appWidgetId in appWidgetIds) {
                updateAppWidget(
                    context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
                )
            }
        }
    }

    override fun onDisabled(context: Context) {
        CountdownWidgetUpdater.stopForegroundUpdates(CountdownWidgetMedium::class.java)
        CountdownWidgetUpdater.cancelBackgroundAlarm(context, CountdownWidgetMedium::class.java)
    }
}