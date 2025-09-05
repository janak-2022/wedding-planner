package de.perfect.weddingplanner

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File
import java.util.Date
import java.util.concurrent.TimeUnit

class CountdownWidgetSmall : AppWidgetProvider() {
    override fun onUpdate(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(
                context, appWidgetManager, appWidgetId, R.layout.countdown_widget_small
            )
        }

        context.startService(Intent(context, CountdownUpdateService::class.java))
    }

    override fun onEnabled(context: Context) {
        context.startService(Intent(context, CountdownUpdateService::class.java))
    }

    override fun onDisabled(context: Context) {
        stopServiceIfNoWidgets(context)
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

        context.startService(Intent(context, CountdownUpdateService::class.java))
    }

    override fun onEnabled(context: Context) {
        context.startService(Intent(context, CountdownUpdateService::class.java))
    }

    override fun onDisabled(context: Context) {
        stopServiceIfNoWidgets(context)
    }
}

fun updateAppWidget(
    context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int, layoutId: Int
) {
    try {
        val views = RemoteViews(context.packageName, layoutId)
        updateAppWidgetCommon(context, views)

        val pendingIntent = PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        views.setOnClickPendingIntent(android.R.id.background, pendingIntent)

        appWidgetManager.updateAppWidget(appWidgetId, views)
    } catch (e: Exception) {
        e.printStackTrace()
    }
}

fun updateAppWidgetCommon(context: Context, views: RemoteViews): RemoteViews {
    val data = HomeWidgetPlugin.getData(context)

    val title = data.getString("title", "") ?: ""

    if (title.isNotEmpty()) {
        val date = data.getString("date", "")?.parseIsoToDate() ?: Date()
        val cover = File("${context.filesDir}${File.separator}${data.getString("cover", "")}")

        if (cover.exists()) {
            views.setImageViewBitmap(R.id.cover, BitmapFactory.decodeFile(cover.absolutePath))
        }

        views.setTextViewText(R.id.title, title)

        timeRemaining(date).let {
            if (it.first > 0) {
                views.setTextViewText(R.id.countdown, it.first.toString())
                views.setTextViewText(R.id.subtitle, "${it.second} Until")
            } else {
                views.setTextViewText(R.id.countdown, "\uD83C\uDF89")
                views.setTextViewText(R.id.subtitle, "It’s Time!")
            }
        }

        if (views.layoutId == R.layout.countdown_widget_medium) {
            views.setTextViewText(R.id.date, date.toLongDateString())
        }
        views.setTextViewText(R.id.message, "")
    } else {
        views.setTextViewText(R.id.title, "")
        views.setTextViewText(R.id.countdown, "")
        views.setTextViewText(R.id.subtitle, "")

        if (views.layoutId == R.layout.countdown_widget_medium) {
            views.setTextViewText(R.id.date, "")
        }
        views.setTextViewText(R.id.message, "No Event")
    }

    return views
}

fun timeRemaining(futureDate: Date): Pair<Int, String> {
    val now = Date()
    val diffMillis = futureDate.time - now.time

    if (diffMillis <= 0) return Pair(0, "")

    val days = TimeUnit.MILLISECONDS.toDays(diffMillis).toInt()
    if (days > 0) return Pair(days, "Days")

    val hours = TimeUnit.MILLISECONDS.toHours(diffMillis).toInt()
    if (hours > 0) return Pair(hours, "Hours")

    val minutes = TimeUnit.MILLISECONDS.toMinutes(diffMillis).toInt()
    if (minutes > 0) return Pair(minutes, "Minutes")

    val seconds = TimeUnit.MILLISECONDS.toSeconds(diffMillis).toInt()
    if (seconds > 0) return Pair(seconds, "Seconds")

    return Pair(0, "")
}