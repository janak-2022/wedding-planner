package de.perfect.weddingplanner

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log

class CountdownWidgetReceiver : BroadcastReceiver() {
    companion object {
        private const val TAG = "CountdownWidgetReceiver"
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == CountdownWidgetUpdater.ACTION_COUNTDOWN_UPDATE) {
            if (CountdownWidgetUpdater.updateWidgetsAndStopIfFinished(context)) {
                Log.d(TAG, "onReceive: Countdown active → restarting updates")
                CountdownWidgetUpdater.startUpdate(context)
            }
        }
    }
}