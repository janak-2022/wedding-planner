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

  String toddMMMMdy() {
    return _formatDateTo('MMMM d, y');
  }

  String toddMMyy(String separator) {
    return _formatDateTo('dd${separator}MM${separator}yy');
  }

  String toYyyyMMdd(String separator) {
    return _formatDateTo('yyyy${separator}MM${separator}dd');
  }

  String todMMMYyyy() {
    return _formatDateTo('d MMM yyyy');
  }
}

extension DurationExtensions on Duration {
  String formatToMMSS() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(inMinutes.remainder(60));
    String seconds = twoDigits(inSeconds.remainder(60));
    return "$minutes:$seconds";
  }
}
