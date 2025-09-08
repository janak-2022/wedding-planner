package de.perfect.weddingplanner

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context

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
        val thisWidget = ComponentName(context, CountdownWidgetMedium::class.java)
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
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_medium
            )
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

    }
}