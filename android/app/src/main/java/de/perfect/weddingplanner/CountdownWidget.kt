package de.perfect.weddingplanner

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin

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
        views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)

        appWidgetManager.updateAppWidget(appWidgetId, views)
    } catch (e: Exception) {
        e.printStackTrace()
    }
}

fun updateAppWidgetCommon(context: Context, views: RemoteViews): RemoteViews {
    val data = HomeWidgetPlugin.getData(context)

    /*val cover = File("${context.filesDir}${File.separator}${data.getString("cover", "")}")

    if (cover.exists()) {
        views.setImageViewBitmap(R.id.cover, BitmapFactory.decodeFile(cover.absolutePath))
    }*/

    /* views.setTextViewText(R.id.title, data.getString("title", ""))
     views.setTextViewText(R.id.countdown, "60")
     views.setTextViewText(R.id.subtitle, "Days Until")*/

    return views
}

@SuppressLint("ImplicitSamInstance")
private fun stopServiceIfNoWidgets(context: Context) {
    val appWidgetManager = AppWidgetManager.getInstance(context)

    val smallIds = appWidgetManager.getAppWidgetIds(
        ComponentName(context, CountdownWidgetSmall::class.java)
    )
    val mediumIds = appWidgetManager.getAppWidgetIds(
        ComponentName(context, CountdownWidgetMedium::class.java)
    )

    if (smallIds.isEmpty() && mediumIds.isEmpty()) {
        context.stopService(Intent(context, CountdownUpdateService::class.java))
    }
}