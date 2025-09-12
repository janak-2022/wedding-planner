package de.perfect.weddingplanner

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.util.Log
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File
import java.util.Date

private const val TAG = "WidgetUtils"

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
        Log.e(TAG, "updateAppWidget failed", e)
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

        val remaining = date.remainingTime()
        Log.d(TAG, remaining.toString())


        return if (!remaining.finished) {
            val (value, unit) = when {
                remaining.years > 0 -> remaining.years to if (remaining.years == 1) "Year" else "Years"
                remaining.months > 0 -> remaining.months to if (remaining.months == 1) "Month" else "Months"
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

data class RemainingTime(
    val years: Int = 0,
    val months: Int = 0,
    val days: Int = 0,
    val hours: Int = 0,
    val minutes: Int = 0,
    val seconds: Int = 0,
    val finished: Boolean = false
) {
    override fun toString(): String {
        if (finished) return "Finished"

        val parts = mutableListOf<String>()
        if (years > 0) parts.add("${years}y")
        if (months > 0) parts.add("${months}m")
        if (days > 0) parts.add("${days}d")
        if (hours > 0) parts.add("${hours}h")
        if (minutes > 0) parts.add("${minutes}m")
        if (seconds > 0) parts.add("${seconds}s")

        return if (parts.isEmpty()) "Finished" else "Time Remaining → ${parts.joinToString(" ")}"
    }
}