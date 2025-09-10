package de.perfect.weddingplanner

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File
import java.util.Date
import java.util.concurrent.TimeUnit

fun updateAppWidget(
    context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int, layoutId: Int
): Boolean {
    return try {
        val views = RemoteViews(context.packageName, layoutId)
        val finished = updateAppWidgetCommon(context, views)

        val pendingIntent = PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        views.setOnClickPendingIntent(android.R.id.background, pendingIntent)
        appWidgetManager.updateAppWidget(appWidgetId, views)

        finished
    } catch (e: Exception) {
        e.printStackTrace()
        false
    }
}

fun updateAppWidgetCommon(context: Context, views: RemoteViews): Boolean {
    val data = HomeWidgetPlugin.getData(context)

    val title = data.getString("title", "") ?: ""

    if (title.isNotEmpty()) {
        val date = data.getString("date", "")?.parseIsoToDate() ?: Date()
        val cover = File("${context.filesDir}${File.separator}${data.getString("cover", "")}")

        if (cover.exists()) {
            views.setImageViewBitmap(R.id.cover, BitmapFactory.decodeFile(cover.absolutePath))
        }

        views.setTextViewText(R.id.title, title)

        val remaining = timeRemaining(date)
        println("timeRemaining: ${remaining.days}d ${remaining.hours}h ${remaining.minutes}m ${remaining.seconds}s")


        return if (!remaining.finished) {
            val (value, unit) = when {
                remaining.days > 0 -> remaining.days to if (remaining.days == 1) "Day" else "Days"
                remaining.hours > 0 -> remaining.hours to if (remaining.hours == 1) "Hour" else "Hours"
                remaining.minutes > 0 -> remaining.minutes to if (remaining.minutes == 1) "Minute" else "Minutes"
                else -> remaining.seconds to if (remaining.seconds == 1) "Second" else "Seconds"
            }

            views.setTextViewText(R.id.countdown, value.toString())
            views.setTextViewText(R.id.subtitle, "$unit Until")
            false
        } else {
            views.setTextViewText(R.id.countdown, "\uD83C\uDF89")
            views.setTextViewText(R.id.subtitle, "It’s Time!")
            true
        }.also {
            if (views.layoutId == R.layout.countdown_widget_medium) {
                views.setTextViewText(R.id.date, date.toLongDateString())
            }
            views.setTextViewText(R.id.message, "")
        }
    } else {
        views.setTextViewText(R.id.title, "")
        views.setTextViewText(R.id.countdown, "")
        views.setTextViewText(R.id.subtitle, "")

        if (views.layoutId == R.layout.countdown_widget_medium) {
            views.setTextViewText(R.id.date, "")
        }
        views.setTextViewText(R.id.message, "No Event")

        return true
    }
}

fun timeRemaining(futureDate: Date): RemainingTime {
    val now = Date()
    var diffMillis = futureDate.time - now.time

    if (diffMillis <= 0) return RemainingTime(finished = true)

    val days = (diffMillis / TimeUnit.DAYS.toMillis(1)).toInt()
    diffMillis -= TimeUnit.DAYS.toMillis(days.toLong())

    val hours = (diffMillis / TimeUnit.HOURS.toMillis(1)).toInt()
    diffMillis -= TimeUnit.HOURS.toMillis(hours.toLong())

    val minutes = (diffMillis / TimeUnit.MINUTES.toMillis(1)).toInt()
    diffMillis -= TimeUnit.MINUTES.toMillis(minutes.toLong())

    val seconds = (diffMillis / 1000).toInt()

    val finished = days <= 0 && hours <= 0 && minutes <= 0 && seconds <= 0

    return RemainingTime(days, hours, minutes, seconds, finished)
}

data class RemainingTime(
    val days: Int = 0,
    val hours: Int = 0,
    val minutes: Int = 0,
    val seconds: Int = 0,
    val finished: Boolean = false
)