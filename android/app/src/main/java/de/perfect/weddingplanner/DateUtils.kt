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
    val formatter = SimpleDateFormat("MMM dd, yyyy", Locale.getDefault())
    return formatter.format(this)
}

fun Date.remainingTime(): RemainingTime {
    var diffMillis = this.time - Date().time

    if (diffMillis <= 0) return RemainingTime(finished = true)

    // Total days
    val totalDays = (diffMillis / TimeUnit.DAYS.toMillis(1)).toInt()
    diffMillis -= TimeUnit.DAYS.toMillis(totalDays.toLong())

    // Calculate years and months from days
    val years = totalDays / 365
    val months = (totalDays % 365) / 30
    val days = (totalDays % 365) % 30

    // Hours as full hours
    val hours = (diffMillis / TimeUnit.HOURS.toMillis(1)).toInt()
    diffMillis -= TimeUnit.HOURS.toMillis(hours.toLong())

    // Minutes as full minutes
    val minutes = (diffMillis / TimeUnit.MINUTES.toMillis(1)).toInt()
    diffMillis -= TimeUnit.MINUTES.toMillis(minutes.toLong())

    // Seconds as full seconds
    val seconds = (diffMillis / 1000).toInt()

    val finished = years <= 0 && months <= 0 && days <= 0 && hours <= 0 && minutes <= 0 && seconds <= 0

    return RemainingTime(
        years = years,
        months = months,
        days = days,
        hours = hours,
        minutes = minutes,
        seconds = seconds,
        finished = finished
    )
}

fun RemainingTime.toMillis(): Long {
    val yearsMillis = TimeUnit.DAYS.toMillis((years * 365).toLong())
    val monthsMillis = TimeUnit.DAYS.toMillis((months * 30).toLong())
    val daysMillis = TimeUnit.DAYS.toMillis(days.toLong())
    val hoursMillis = TimeUnit.HOURS.toMillis(hours.toLong())
    val minutesMillis = TimeUnit.MINUTES.toMillis(minutes.toLong())
    val secondsMillis = TimeUnit.SECONDS.toMillis(seconds.toLong())

    return yearsMillis + monthsMillis + daysMillis + hoursMillis + minutesMillis + secondsMillis
}