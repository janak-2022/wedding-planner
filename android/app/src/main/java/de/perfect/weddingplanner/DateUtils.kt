package de.perfect.weddingplanner

import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone
import java.util.concurrent.TimeUnit

fun String.parseIsoToDate(): Date? {
    return try {
        val isoFormat = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS", Locale.getDefault())
        isoFormat.timeZone = TimeZone.getDefault()
        isoFormat.parse(this)
    } catch (e: Exception) {
        e.printStackTrace()
        null
    }
}

fun Date.toLongDateString(): String {
    val formatter = SimpleDateFormat("MMM dd, yyyy", Locale.getDefault())
    return formatter.format(this)
}

fun RemainingTime.toMillis(): Long {
    return days * TimeUnit.DAYS.toMillis(1) + hours * TimeUnit.HOURS.toMillis(1) + minutes * TimeUnit.MINUTES.toMillis(
        1
    ) + seconds * 1000
}