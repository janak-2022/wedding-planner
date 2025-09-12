import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeExt on DateTime {
  String _formatDateTo(String format) {
    return DateFormat(format).format(this);
  }

  String toDateTime() {
    return _formatDateTo('yyMMdd_HHmmss');
  }

  String toYYYY() {
    return _formatDateTo('yyyy');
  }

  String toMMM() {
    return _formatDateTo('MMM');
  }

  String toMMMdy() {
    return _formatDateTo('MMMM d, y');
  }

  String toddMMyy(String separator) {
    return _formatDateTo('dd${separator}MM${separator}yy');
  }

  String toddMMyyyy(String separator) {
    return _formatDateTo('dd${separator}MM${separator}yyyy');
  }

  String toYyyyMMdd(String separator) {
    return _formatDateTo('yyyy${separator}MM${separator}dd');
  }

  String todMMMYyyy() {
    return _formatDateTo('d MMM yyyy');
  }

  String todMMMMYyyy() {
    return _formatDateTo('d MMMM yyyy');
  }

  String todMMMYy() {
    return _formatDateTo('d MMM yy');
  }

  String todMMM() {
    return _formatDateTo('d MMM');
  }

  String todMM() {
    return _formatDateTo('d/MM');
  }

  String toMMMYy() {
    return _formatDateTo('MMM yy');
  }

  String toStartDate() {
    final date = DateTime(year, month, 1);
    return date.todMMM();
  }

  String toEndDate() {
    final date = DateTime(year, month + 1, 0);
    return date.todMMM();
  }

  bool get isAfterToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(year, month, day);
    return target.isAfter(today);
  }

  bool get isBeforeToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(year, month, day);
    return target.isBefore(today);
  }

  // Time formatting methods
  String toHHmm() {
    return _formatDateTo('HH:mm');
  }

  String toHHmmss() {
    return _formatDateTo('HH:mm:ss');
  }

  String toHmma() {
    return _formatDateTo('h:mm a');
  }

  String toHmmssa() {
    return _formatDateTo('h:mm:ss a');
  }

  String formatSlot({
    required TimeOfDay startTime,
    required TimeOfDay endTime,
  }) {
    final dayStr = DateFormat('EEEE').format(this);
    DateTime toDt(TimeOfDay t) => DateTime(year, month, day, t.hour, t.minute);

    final start = toDt(startTime);
    final end = toDt(endTime);
    final tf = DateFormat('h:mm a');

    return '$dayStr, ${tf.format(start)}–${tf.format(end)}';
  }

  String formatFullDateSlot({
    required TimeOfDay startTime,
    required TimeOfDay endTime,
  }) {
    final dateStr = DateFormat('dd MMM yyyy').format(this);
    DateTime toDt(TimeOfDay t) => DateTime(year, month, day, t.hour, t.minute);

    final start = toDt(startTime);
    final end = toDt(endTime);
    final tf = DateFormat('h:mm a');

    return '$dateStr, ${tf.format(start)}–${tf.format(end)}';
  }

  DateTime at(TimeOfDay? time) {
    if (time == null) return this;
    return DateTime(year, month, day, time.hour, time.minute);
  }

  int getRemainingDays() {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(this.year, this.month, this.day);

    final difference = target.difference(today).inDays;

    return difference > 0 ? difference : 0;
  }

  int getRemainingWeeks() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(this.year, this.month, this.day);

    final difference = target.difference(today).inDays;

    if (difference <= 0) return 0;

    final weeks = (difference / 7).ceil();

    return weeks;
  }

  DateTime getMonthEndDate() {
    return DateTime(year, month + 1, day, hour, minute, second);
  }

  DateTime getYearEndDate() {
    return DateTime(year + 1, month, day, hour, minute, second);
  }

  DateTime? copy() {
    try {
      return DateTime(
        year,
        month,
        day,
        hour,
        minute,
        second,
        millisecond,
        microsecond,
      );
    } catch (_) {
      return null;
    }
  }
}

extension DurationExtensions on Duration {
  String formatToMMSS() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(inMinutes.remainder(60));
    String seconds = twoDigits(inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  Duration safeDuration() {
    if (this.inSeconds < 0) return Duration.zero;
    return this;
  }

  int get years => inDays ~/ 365;

  int get months => (inDays % 365) ~/ 30;

  int get days => (inDays % 365) % 30;

  int get hours => inHours % 24;

  int get minutes => inMinutes % 60;

  int get seconds => inSeconds % 60;

  String formatTwoDigits(int n) => n.toString().padLeft(2, '0');
}
