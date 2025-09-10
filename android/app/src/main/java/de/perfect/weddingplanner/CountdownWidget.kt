package de.perfect.weddingplanner

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent

/**
 * Base class for countdown widgets.
 * Subclasses only need to provide a layoutId.
 */
abstract class BaseCountdownWidget(private val layoutId: Int) : AppWidgetProvider() {

    override fun onUpdate(context: Context, widgetManager: AppWidgetManager, widgetIds: IntArray) {
        CountdownWidgetUpdater.startForegroundUpdates(context, this::class.java, layoutId)
        CountdownWidgetUpdater.maybeScheduleBackgroundAlarm(context, this::class.java)

        for (widgetId in widgetIds) {
            updateAppWidget(context, widgetManager, widgetId, layoutId)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == CountdownWidgetUpdater.ACTION_COUNTDOWN_UPDATE) {
            val widgetManager = AppWidgetManager.getInstance(context)
            val widgetIds = widgetManager.getAppWidgetIds(ComponentName(context, this::class.java))
            for (widgetId in widgetIds) {
                updateAppWidget(context, widgetManager, widgetId, layoutId)
            }
        }
    }

    override fun onDisabled(context: Context) {
        CountdownWidgetUpdater.stopForegroundUpdates(this::class.java)
        CountdownWidgetUpdater.cancelBackgroundAlarm(context, this::class.java)
    }
}

/** Small widget variant */
class CountdownWidgetSmall : BaseCountdownWidget(R.layout.countdown_widget_small)

/** Medium widget variant */
class CountdownWidgetMedium : BaseCountdownWidget(R.layout.countdown_widget_medium)
