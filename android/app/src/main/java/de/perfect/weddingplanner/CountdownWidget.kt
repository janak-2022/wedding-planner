package de.perfect.weddingplanner

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context

/**
 * Base class for countdown widgets.
 * Subclasses only need to provide a layoutId.
 */
abstract class BaseCountdownWidget(private val layoutId: Int) : AppWidgetProvider() {
    override fun onUpdate(context: Context, widgetManager: AppWidgetManager, widgetIds: IntArray) {
        CountdownWidgetUpdater.startUpdate(context)

        for (widgetId in widgetIds) {
            updateAppWidget(context, widgetManager, widgetId, layoutId)
        }
    }

    override fun onDisabled(context: Context) {
        CountdownWidgetUpdater.stopUpdate(context)
    }
}

/** Small widget variant */
class CountdownWidgetSmall : BaseCountdownWidget(R.layout.countdown_widget_small)

/** Medium widget variant */
class CountdownWidgetMedium : BaseCountdownWidget(R.layout.countdown_widget_medium)
