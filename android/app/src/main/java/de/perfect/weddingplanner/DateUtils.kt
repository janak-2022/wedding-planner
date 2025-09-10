package de.perfect.weddingplanner

import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone
import java.util.concurrent.TimeUnit
import kotlin.math.ceil

fun String.parseIsoToDate(): Date? = runCatching {
    val isoFormat = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS", Locale.getDefault())
    isoFormat.timeZone = TimeZone.getDefault() // interpret as local time
    isoFormat.parse(this)
}.getOrElse {
    it.printStackTrace()
    null
}

fun Date.toLongDateString(): String {
    val formatter = SimpleDateFormat("MMMM dd, yyyy", Locale.getDefault())
    return formatter.format(this)
}

fun Date.remainingTime(): RemainingTime {
    var diffMillis = this.time - Date().time

    if (diffMillis <= 0) return RemainingTime(finished = true)

    // Days as full days
    val days = (diffMillis / TimeUnit.DAYS.toMillis(1)).toInt()
    diffMillis -= TimeUnit.DAYS.toMillis(days.toLong())

    // Hours as full hours
    val hours = (diffMillis / TimeUnit.HOURS.toMillis(1)).toInt()
    diffMillis -= TimeUnit.HOURS.toMillis(hours.toLong())

    // Minutes rounded up if any leftover milliseconds
    val minutes = ceil(diffMillis.toDouble() / TimeUnit.MINUTES.toMillis(1)).toInt()

    val finished = days <= 0 && hours <= 0 && minutes <= 0

    return RemainingTime(days, hours, minutes, 0, finished)
}

fun RemainingTime.toMillis(): Long {
    val daysMillis = TimeUnit.DAYS.toMillis(days.toLong())
    val hoursMillis = TimeUnit.HOURS.toMillis(hours.toLong())
    val minutesMillis = TimeUnit.MINUTES.toMillis(minutes.toLong())
    val secondsMillis = TimeUnit.SECONDS.toMillis(seconds.toLong())

    return daysMillis + hoursMillis + minutesMillis + secondsMillis
}